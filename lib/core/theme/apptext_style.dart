import 'package:flutter/material.dart';
import 'package:terrun/core/theme/sized.dart';

class AppTextStyles {
  AppTextStyles._();

  // ================= HEADINGS =================

  static TextStyle headingLarge({
    double fontSize = Sizes.fontHeading,
    FontWeight fontWeight = FontWeight.w800,
  }) => TextStyle(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: Colors.white,
  );

  static TextStyle headingMedium({
    double fontSize = Sizes.fontXxl,
    FontWeight fontWeight = FontWeight.w700,
  }) => TextStyle(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: Colors.white,
  );

  static TextStyle headingSmall({
    double fontSize = Sizes.fontXl,
    FontWeight fontWeight = FontWeight.w600,
  }) => TextStyle(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: Colors.white,
  );

  // ================= BODY =================

  static TextStyle bodyLarge({
    double fontSize = Sizes.fontLg,
    FontWeight fontWeight = FontWeight.w500,
  }) => TextStyle(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: Colors.black,
  );

  static TextStyle bodyMedium({
    double fontSize = Sizes.fontMd,
    FontWeight fontWeight = FontWeight.w400,
  }) => TextStyle(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: Colors.black,
  );

  static TextStyle bodySmall({
    double fontSize = Sizes.fontSm,
    FontWeight fontWeight = FontWeight.w400,
  }) => TextStyle(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: Colors.black,
  );

  static TextStyle bodyExtraSmall({
    double fontSize = Sizes.fontXs,
    FontWeight fontWeight = FontWeight.w400,
  }) => TextStyle(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: Colors.black,
  );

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
