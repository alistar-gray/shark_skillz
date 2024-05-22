
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sharkSkills/Components/autoSizeText.dart';

import 'Color.dart';

skranjiRegular(
    {double? fontSize,
    color,
    fontWeight,
    double? latterSpacing,
    TextOverflow? textOverflow}) {
  return TextStyle(
      fontSize: fontSize ?? 18,
      color: color ?? DynamicColors.whiteColor,
      fontWeight: fontWeight ?? FontWeight.w100,
      fontFamily: 'josefRegular',
      letterSpacing: latterSpacing ?? 0,
      overflow: textOverflow);
}

skranjiBold(
    {double? fontSize,
    color,
    fontWeight,
    double? latterSpacing,
    fontStyle,
    TextOverflow? textOverflow}) {
  return TextStyle(
      fontSize: fontSize ?? 18,
      fontStyle: fontStyle ?? FontStyle.normal,
      color: color ?? DynamicColors.whiteColor,
      fontWeight: fontWeight ?? FontWeight.w500,
      fontFamily: 'josefBold',
      letterSpacing: latterSpacing ?? 0,
      overflow: textOverflow);
}

josefRegular(
    {double? fontSize,
    color,
    fontWeight,
    double? latterSpacing,
    fontStyle,
    TextOverflow? textOverflow}) {
  return TextStyle(
      fontSize: fontSize ?? 18,
      fontStyle: fontStyle ?? FontStyle.normal,
      color: color ?? DynamicColors.whiteColor,
      fontWeight: fontWeight ?? FontWeight.w500,
      fontFamily: 'josefRegular',
      letterSpacing: latterSpacing ?? 0,
      overflow: textOverflow);
}

josefBold(
    {double? fontSize,
    color,
    fontWeight,
    double? latterSpacing,
    fontStyle,
    TextOverflow? textOverflow}) {
  return TextStyle(
      fontSize: fontSize ?? 18,
      fontStyle: fontStyle ?? FontStyle.normal,
      color: color ?? DynamicColors.whiteColor,
      fontWeight: fontWeight ?? FontWeight.w500,
      fontFamily: 'josefBold',
      letterSpacing: latterSpacing ?? 0,
      overflow: textOverflow);
}

josefLight(
    {double? fontSize,
    color,
    fontWeight,
    double? latterSpacing,
    fontStyle,
    TextOverflow? textOverflow}) {
  return TextStyle(
      fontSize: fontSize ?? 18,
      fontStyle: fontStyle ?? FontStyle.normal,
      color: color ?? DynamicColors.whiteColor,
      fontWeight: fontWeight ?? FontWeight.w500,
      fontFamily: 'josefLight',
      letterSpacing: latterSpacing ?? 0,
      overflow: textOverflow);
}


autoSizeTextWidget(
    {String? text, double? fontSize, double? maxFontSize, otherStyling}) {
  return AutoSizeText(
    text!,
    minFontSize: fontSize ?? 25,
    maxFontSize: maxFontSize ?? 15,
    style: otherStyling ?? skranjiRegular(),
  );
}

String testImage =
    'https://thumbs.dreamstime.com/b/environment-earth-day-hands-trees-growing-seedlings-bokeh-green-background-female-hand-holding-tree-nature-field-gra-130247647.jpg';
String formatHHMMSS(int seconds) {
  int hours = (seconds / 3600).truncate();
  seconds = (seconds % 3600).truncate();
  int minutes = (seconds / 60).truncate();

  String hoursStr = (hours).toString().padLeft(2, '0');
  String minutesStr = (minutes).toString().padLeft(2, '0');
  String secondsStr = (seconds % 60).toString().padLeft(2, '0');

  if (hours == 0) {
    return "$minutesStr:$secondsStr";
  }

  return "$hoursStr:$minutesStr:$secondsStr";
}

String getNames(data) {
  return "${data.firstName} ${data.lastName}".capitalizeFirst!;
}
