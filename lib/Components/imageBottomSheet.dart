
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/Color.dart';
import 'package:sharkSkills/Components/TextStyle.dart';

class ImageBottomSheet {
  static bottomSheet(context,
      {GestureTapCallback? onCameraTap, GestureTapCallback? onGalleryTap,String camera = "Camera",String gallery = "Gallery"}) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext abc) {
          return Container(
            decoration: BoxDecoration(color: DynamicColors.primaryColor),
            child: Wrap(
              children: [
                ListTile(
                  onTap: onCameraTap!,
                  leading: Icon(
                    Icons.camera_alt,
                    color: DynamicColors.primaryColorDark,
                  ),
                  title: Text(
                    camera,
                    style: skranjiRegular(
                        fontSize: 15.0, color: DynamicColors.primaryColorDark),
                  ),
                ),
                ListTile(
                  onTap: onGalleryTap!,
                  leading: Icon(
                    Icons.image,
                    color: DynamicColors.primaryColorDark,
                  ),
                  title: Text(

                    gallery,
                    style: skranjiRegular(
                        fontSize: 15.0, color: DynamicColors.primaryColorDark),
                  ),
                ),
                ListTile(
                  onTap: () {
                    Get.back();
                  },
                  leading: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: DynamicColors.primaryColor),
                    ),
                    child: Icon(
                      Icons.close,
                      color: DynamicColors.primaryColorDark,
                    ),
                  ),
                  title: Text(
                    'Cancel',
                    style: skranjiRegular(
                        fontSize: 15.0, color: DynamicColors.primaryColorDark),
                  ),
                ),
              ],
            ),
          );
        });
  }
}
