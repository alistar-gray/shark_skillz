import 'package:sharkSkills/Components/TextStyle.dart';
import 'package:flutter/material.dart';

import 'Color.dart';



class CustomButton extends StatelessWidget {
  CustomButton({
    super.key,
    this.onTap,
    this.decoration,
    this.borderRadius,
    this.border,
    this.color,
    this.isLong = true,
    this.borderColor,
    this.buttonPrimaryColor,
    this.buttonSecondaryColor,
    this.text = "",
    this.style,
    this.child,
    this.padding = EdgeInsets.zero,
    this.margin = EdgeInsets.zero,
  });
  final VoidCallback? onTap;
  final BoxDecoration? decoration;
  final BorderRadius? borderRadius;
  final Border? border;
  final Color? color;
  final Color? buttonPrimaryColor;
  final Color? buttonSecondaryColor;
  final Color? borderColor;
  final String? text;
  final bool isLong;
  final TextStyle? style;
  final Widget? child;
  final EdgeInsets? padding;
  final EdgeInsets? margin;

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: onTap,
        child: ClipRRect(
            borderRadius: borderRadius ?? BorderRadius.circular(10),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                   buttonPrimaryColor?? DynamicColors.buttonPrimaryColor,
                   buttonSecondaryColor?? DynamicColors.buttonSecondaryColor,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,

                )
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 1,left: 1,right: 1,bottom: 5),
                child: Container(
                  padding: padding,
                  margin: margin,
                  decoration: decoration ??
                      BoxDecoration(
                          borderRadius: borderRadius ?? BorderRadius.circular(10),
                          color: color ?? DynamicColors.buttonColor,
                          border: border ??
                              Border.all(
                                  color: borderColor ?? DynamicColors.textColor)),
                  child: isLong == true
                      ? child ??
                          Center(
                              child: Text(
                            text!,
                            style: style ?? skranjiRegular(),
                          ))
                      : child ??
                          Text(
                            text!,
                            style: style ?? skranjiRegular(),
                          ),
                ),
              ),
            )));
  }
}
class CustomContainer extends StatelessWidget {
  CustomContainer({
    super.key,
    this.onTap,
    this.decoration,
    this.borderRadius,
    this.border,
    this.color,
    this.borderColor,
    this.buttonPrimaryColor,
    this.buttonSecondaryColor,
    this.buttonGradientColor1,
    this.buttonGradientColor2,
    this.child,
    this.height,
    this.isGradient = false,
    this.width,
    this.contentPadding,
    this.padding = EdgeInsets.zero,
    this.margin = EdgeInsets.zero,
  });
  final VoidCallback? onTap;
  final BoxDecoration? decoration;
  final BorderRadius? borderRadius;
  final Border? border;
  final Color? color;
  final bool? isGradient;
  final double? height;
  final double? width;
  final EdgeInsets? contentPadding;
  final Color? buttonPrimaryColor;
  final Color? buttonSecondaryColor;
  final Color? buttonGradientColor1;
  final Color? buttonGradientColor2;
  final Color? borderColor;
  final Widget? child;
  final EdgeInsets? padding;
  final EdgeInsets? margin;

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: onTap,
        child: ClipRRect(
            borderRadius: borderRadius ?? BorderRadius.circular(10),
            child: Container(
              height:height,
              width:width,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                   buttonPrimaryColor?? DynamicColors.buttonPrimaryColor,
                   buttonSecondaryColor?? DynamicColors.buttonSecondaryColor,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,

                )
              ),
              child: Padding(
                padding: contentPadding?? EdgeInsets.only(top: 1,left: 1,right: 1,bottom: 3),
                child: Container(
                  padding: padding,
                  margin: margin,
                  decoration: decoration ??
                      BoxDecoration(
                          borderRadius: borderRadius ?? BorderRadius.circular(10),
                          color:isGradient == true?null: color ?? DynamicColors.buttonColor,
                          gradient: isGradient == false?null:
                          LinearGradient(
                            colors: [
                             buttonGradientColor1?? DynamicColors.buttonPrimaryColor,
                             buttonGradientColor2?? DynamicColors.buttonSecondaryColor,
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,

                          ),
                          border: border ??
                              Border.all(
                                  color: borderColor ?? Colors.transparent)),
                  child: child,
                ),
              ),
            )));
  }
}
