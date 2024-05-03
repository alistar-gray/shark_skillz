import 'dart:io';

import 'package:sharkSkills/Components/Color.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import 'Dummy.dart';

class CircleImage extends StatelessWidget {
  CircleImage(
      {this.imageString,
      this.customHeight = 15,
      this.customWidth = 4,
      this.borderColor,
      this.borderThickness = 0.5,
      this.isInitials});
 final dynamic imageString;
 final double customHeight;
 final double customWidth;
 final Color? borderColor;
 final double borderThickness;
 final String? isInitials;
  @override
  Widget build(BuildContext context) {
    if (isInitials != null) {
      return CircleAvatar(
          radius: MediaQuery.of(context).size.height /
              (customHeight - borderThickness),
          backgroundColor: borderColor ?? DynamicColors.primaryColor,
          child: Padding(
              padding: const EdgeInsets.all(1.0),
              child: CircleAvatar(
                backgroundColor: borderColor ?? DynamicColors.primaryColor,
                radius:
                    MediaQuery.of(context).size.height / (customHeight - 0.5),
                child: Text(isInitials![0].toUpperCase()),
              )));
    } else {
      return CircleAvatar(
        radius: MediaQuery.of(context).size.height /
            (customHeight - borderThickness),
        backgroundColor: borderColor ?? DynamicColors.primaryColor,
        child: Padding(
            padding: const EdgeInsets.all(1.0),
            child: imageString == null
                ? CircleAvatar(
                    backgroundColor: borderColor ?? DynamicColors.primaryColor,
                    radius: MediaQuery.of(context).size.height /
                        (customHeight - 0.5),
                    backgroundImage: imageString == null
                        ? CachedNetworkImageProvider(
                            dummyProfile,
                            // fit: BoxFit.fill,
                          )
                        : CachedNetworkImageProvider(
                            imageString.path,
                          ),
                  )
                : imageString.runtimeType == String
                    ? CircleAvatar(
                        radius: MediaQuery.of(context).size.height /
                            (customHeight - 0.5),
                        backgroundColor: DynamicColors.whiteColor,
                        // backgroundImage: CachedNetworkImageProvider(imageString),
                        child: CachedNetworkImage(
                          imageUrl: imageString,
                          fit: BoxFit.cover,
                          imageBuilder: (context, imageProvider) =>
                              CircleAvatar(
                            radius: MediaQuery.of(context).size.height /
                                (customHeight - 0.5),
                            backgroundImage:
                                CachedNetworkImageProvider(imageString),
                          ),
                          placeholder: (context, url) =>
                              Center(child: CircularProgressIndicator()),
                          errorWidget: (context, url, error) => Icon(
                            Icons.error,
                            color: DynamicColors.borderGrey,
                          ),
                        ))
                    : !imageString.path.toString().contains("http")
                        ? CircleAvatar(
                            radius: MediaQuery.of(context).size.height /
                                (customHeight - 0.5),
                            backgroundImage: FileImage(
                              File(imageString.path),
                            ))
                        : CircleAvatar(
                            radius: MediaQuery.of(context).size.height /
                                (customHeight - 0.5),
                            // backgroundImage: CachedNetworkImageProvider(imageString),
                            child: CachedNetworkImage(
                              imageUrl: imageString.path,
                              fit: BoxFit.cover,
                              imageBuilder: (context, imageProvider) =>
                                  CircleAvatar(
                                radius: MediaQuery.of(context).size.height /
                                    (customHeight - 0.5),
                                backgroundImage: CachedNetworkImageProvider(
                                    imageString.path),
                              ),
                              placeholder: (context, url) =>
                                  Center(child: CircularProgressIndicator()),
                              errorWidget: (context, url, error) =>
                                  Icon(Icons.error),
                            ))),
      );
    }
  }
}

class CoverImage extends StatelessWidget {
  CoverImage(
      {this.imageString,
      required this.customHeight,
      required this.customWidth,
      this.borderColor,
      this.borderThickness = 0.5,
      this.onClick,
      required this.iconColor});
  final String? imageString;
  final GestureTapCallback? onClick;
  final double customHeight;
  final double customWidth;
  final Color? borderColor;
  final double borderThickness;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return imageString == null
        ? Container(
            height: customHeight,
            width: customWidth,
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.cover,
                image: CachedNetworkImageProvider(coverDummyImage),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 10, bottom: 10),
                  child: InkWell(
                    onTap: onClick ?? () {},
                    child: Icon(
                      Icons.camera_alt,
                      color: iconColor ?? DynamicColors.primaryColor,
                    ),
                  ),
                )
              ],
            ),
          )
        : imageString.toString().contains("http")
            ? SizedBox(
                height: customHeight,
                width: customWidth,
                child: Stack(
                  children: [
                    SizedBox(
                      height: customHeight,
                      width: customWidth,
                      child: CachedNetworkImage(imageUrl:
                        imageString!,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      bottom: 5,
                      right: 5,
                      child: Padding(
                          padding: const EdgeInsets.only(right: 10, bottom: 10),
                          child: InkWell(
                            onTap: onClick ?? () {},
                            child: Icon(
                              Icons.camera_alt,
                              color: iconColor ?? DynamicColors.primaryColor,
                            ),
                          )),
                    )
                  ],
                ),
              )
            : !imageString.toString().contains("http")
                ? SizedBox(
                    height: customHeight,
                    width: customWidth,
                    child: Stack(
                      children: [
                        SizedBox(
                          height: customHeight,
                          width: customWidth,
                          child: Image.file(
                            File(imageString!),
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          bottom: 5,
                          right: 5,
                          child: Padding(
                              padding:
                                  const EdgeInsets.only(right: 10, bottom: 10),
                              child: InkWell(
                                onTap: onClick ?? () {},
                                child: Icon(
                                  Icons.camera_alt,
                                  color:
                                      iconColor ?? DynamicColors.primaryColor,
                                ),
                              )),
                        )
                      ],
                    ),
                  )
                : Container(
                    height: customHeight,
                    width: customWidth,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: CachedNetworkImageProvider(coverDummyImage),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 10, bottom: 10),
                          child: InkWell(
                            onTap: onClick ?? () {},
                            child: Icon(
                              Icons.camera_alt,
                              color: iconColor ?? DynamicColors.primaryColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
  }
}
