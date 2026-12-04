import 'package:flutter/material.dart';
import 'package:terrun/core/theme/sized.dart';

class AppTextStyles {
  AppTextStyles._();

  // ================= HEADINGS =================

  static TextStyle headingLarge({
    double fontSize = Sizes.fontHeading,
    FontWeight fontWeight = FontWeight.w800,
    Color fontColor = Colors.black,
  }) => TextStyle(fontSize: fontSize, fontWeight: fontWeight, color: fontColor);

  static TextStyle headingMedium({
    double fontSize = Sizes.fontXxl,
    FontWeight fontWeight = FontWeight.w700,
    Color fontColor = Colors.black,
  }) => TextStyle(fontSize: fontSize, fontWeight: fontWeight, color: fontColor);

  static TextStyle headingSmall({
    double fontSize = Sizes.fontXl,
    FontWeight fontWeight = FontWeight.w600,
    Color fontcolor = Colors.white,
  }) => TextStyle(fontSize: fontSize, fontWeight: fontWeight, color: fontcolor);

  // ================= BODY =================

  static TextStyle bodyLarge({
    double fontSize = Sizes.fontLg,
    FontWeight fontWeight = FontWeight.w500,
    Color fontColor = Colors.black,
  }) => TextStyle(fontSize: fontSize, fontWeight: fontWeight, color: fontColor);

  static TextStyle bodyMedium({
    double fontSize = Sizes.fontMd,
    FontWeight fontWeight = FontWeight.w400,
    Color fontColor = Colors.black,
  }) => TextStyle(fontSize: fontSize, fontWeight: fontWeight, color: fontColor);

  static TextStyle bodySmall({
    double fontSize = Sizes.fontSm,
    FontWeight fontWeight = FontWeight.w400,
    Color fontColor = Colors.black,
  }) => TextStyle(fontSize: fontSize, fontWeight: fontWeight, color: fontColor);

  static TextStyle bodyExtraSmall({
    double fontSize = Sizes.fontXs,
    FontWeight fontWeight = FontWeight.w400,
    Color fontColor = Colors.black,
  }) => TextStyle(fontSize: fontSize, fontWeight: fontWeight, color: fontColor);

  // ================= BUTTON =================

  static TextStyle button({
    double fontSize = Sizes.fontXl,
    FontWeight fontWeight = FontWeight.w700,
  }) => TextStyle(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: Colors.black,
  );
}
