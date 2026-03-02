import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/colors.dart';
import 'package:gic_mobile/constants/font_family.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GicTextStyle {
  GicTextStyle._();

  static const robotoFont = FontFamily.roboto;
  static const latoFont = FontFamily.lato;

  static const FontWeight weightRegular = FontWeight.w400;
  static const FontWeight weightMedium = FontWeight.w500;
  static const FontWeight weightBold = FontWeight.bold;

  static const Color colorDefault = GicColors.black1;
  static const Color colorPrimary = GicColors.orange1;

  static TextStyle h1 = TextStyle(
    fontSize: 96.sp,
    fontFamily: latoFont,
    fontWeight: weightRegular,
    color: colorDefault,
  );
  static TextStyle h2 = TextStyle(
    fontSize: 60.sp,
    fontFamily: latoFont,
    fontWeight: weightRegular,
    color: colorDefault,
  );
  static TextStyle h3 = TextStyle(
    fontSize: 48.sp,
    fontFamily: latoFont,
    fontWeight: weightRegular,
    color: colorDefault,
  );
  static TextStyle h4 = TextStyle(
    fontSize: 24.sp,
    fontFamily: latoFont,
    fontWeight: weightBold,
    color: colorDefault,
  );
  static TextStyle h5 = TextStyle(
    fontSize: 18.sp,
    fontFamily: latoFont,
    fontWeight: weightBold,
    color: colorDefault,
  );
  static TextStyle h6 = TextStyle(
    fontSize: 14.sp,
    fontFamily: latoFont,
    fontWeight: weightMedium,
    color: colorDefault,
  );
  static TextStyle h6Bold = TextStyle(
    fontSize: 14.sp,
    fontFamily: latoFont,
    fontWeight: weightBold,
    color: colorDefault,
  );
  static TextStyle h7 = TextStyle(
    fontSize: 12.sp,
    fontFamily: latoFont,
    fontWeight: weightMedium,
    color: colorDefault,
  );
  static TextStyle h8 = TextStyle(
    fontSize: 10.sp,
    fontFamily: latoFont,
    fontWeight: weightMedium,
    color: colorDefault,
  );

  static TextStyle body1 = TextStyle(
    fontSize: 16.sp,
    fontFamily: robotoFont,
    fontWeight: weightRegular,
    color: colorDefault,
  );
  static TextStyle body2 = TextStyle(
    fontSize: 14.sp,
    fontFamily: robotoFont,
    fontWeight: weightMedium,
    color: colorDefault,
  );
  static TextStyle body3 = TextStyle(
    fontSize: 14.sp,
    fontFamily: robotoFont,
    fontWeight: weightRegular,
    color: colorDefault,
  );
  static TextStyle body4 = TextStyle(
    fontSize: 12.sp,
    fontFamily: robotoFont,
    fontWeight: weightMedium,
    color: colorDefault,
  );
  static TextStyle body5 = TextStyle(
    fontSize: 12.sp,
    fontFamily: robotoFont,
    fontWeight: weightRegular,
    color: colorDefault,
  );

  static TextStyle button1 = TextStyle(
    fontSize: 14.sp,
    fontFamily: latoFont,
    fontWeight: weightMedium,
    color: colorDefault,
  );
  static TextStyle button2 = TextStyle(
    fontSize: 12.sp,
    fontFamily: robotoFont,
    fontWeight: weightMedium,
    color: colorDefault,
  );

  static TextStyle caption1 = TextStyle(
    fontSize: 14.sp,
    fontFamily: robotoFont,
    fontWeight: weightRegular,
    color: colorDefault,
  );
  static TextStyle caption2 = TextStyle(
    fontSize: 8.sp,
    fontFamily: robotoFont,
    fontWeight: weightMedium,
    color: colorDefault,
  );

  static TextStyle medium10 = TextStyle(
    fontSize: 10.sp,
    fontFamily: robotoFont,
    fontWeight: weightMedium,
    color: colorDefault,
  );

  static TextStyle label = TextStyle(
    fontSize: 12.sp,
    fontFamily: robotoFont,
    fontWeight: weightRegular,
    color: colorDefault,
  );
  static TextStyle label1 = TextStyle(
    fontSize: 24.sp,
    fontFamily: robotoFont,
    fontWeight: weightRegular,
    color: colorDefault,
  );
  static TextStyle label2 = TextStyle(
    fontSize: 18.sp,
    fontFamily: robotoFont,
    fontWeight: weightRegular,
    color: colorDefault,
  );

  static TextStyle labelButton = TextStyle(
    fontSize: 12.sp,
    fontFamily: robotoFont,
    fontWeight: weightBold,
    color: colorPrimary,
  );
}
