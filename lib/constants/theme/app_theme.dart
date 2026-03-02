import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/constants.dart';

class AppTheme {
  AppTheme._();

  static final ThemeData lightTheme = ThemeData(
    fontFamily: FontFamily.roboto,
    textTheme: gicTextTheme,
    brightness: Brightness.light,
    // primarySwatch: MaterialColor(GicColors.orange1, AppColors.orange),
    primaryColor: GicColors.orange1,
    primaryColorLight: GicColors.orange1,
    primaryColorDark: GicColors.orange1,
    textButtonTheme: gicTextButtonTheme,
    outlinedButtonTheme: gicOutlineButtonTheme,
    elevatedButtonTheme: gicElevatedButtonTheme,
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: gicAppBarTheme,
    dividerColor: GicColors.black5,
    inputDecorationTheme: gicInputDecorationTheme,
    textSelectionTheme: gicTextSelectionTheme,
    tabBarTheme: gicTabBarTheme,
    colorScheme: gicColorScheme,
  );

  static final ThemeData darkTheme = lightTheme
    ..copyWith(
      brightness: Brightness.dark,
      primaryColor: GicColors.orange1,
    );

  static TextTheme gicTextTheme = TextTheme(
    displayLarge: GicTextStyle.h1,
    displayMedium: GicTextStyle.h2,
    displaySmall: GicTextStyle.h3,
    headlineMedium: GicTextStyle.h4,
    headlineSmall: GicTextStyle.h5,
    titleLarge: GicTextStyle.h6,
    titleMedium: GicTextStyle.body1,
    titleSmall: GicTextStyle.body2,
    bodyLarge: GicTextStyle.body3,
    bodyMedium: GicTextStyle.body4,
    labelLarge: GicTextStyle.button1,
    bodySmall: GicTextStyle.caption1,
  );

  static final gicTextButtonTheme = TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: GicColors.orange1,
    ),
  );

  static final gicOutlineButtonTheme = OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: GicColors.orange1,
    ),
  );

  static final gicElevatedButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: GicColors.orange1,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 24),
      elevation: 0,
      textStyle: GicTextStyle.h5.copyWith(color: GicColors.white),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    ),
  );

  static final gicAppBarTheme = AppBarTheme(
    backgroundColor: GicColors.white,
    elevation: 1,
    titleTextStyle: GicTextStyle.caption1.copyWith(color: Colors.orange),
    centerTitle: true,
    iconTheme: const IconThemeData(color: GicColors.black),
  );

  static const gicInputDecorationTheme = InputDecorationTheme(
    focusColor: GicColors.orange1,
    focusedBorder: UnderlineInputBorder(
      borderSide: BorderSide(color: GicColors.orange1),
    ),
  );

  static const gicTextSelectionTheme = TextSelectionThemeData(
    cursorColor: GicColors.orange1,
  );

  static final gicColorScheme =
      ColorScheme.fromSwatch(primarySwatch: Colors.orange).copyWith(
    primary: GicColors.orange1,
    onPrimary: GicColors.white,
    secondary: GicColors.orange1,
    onSecondary: GicColors.white,
          error: GicColors.red       ,
  );

  static const gicTabBarTheme = TabBarTheme(
    labelColor: GicColors.black,
    indicator: BoxDecoration(
      border: Border(
        bottom: BorderSide(color: GicColors.orange1, width: 2),
      ),
    ),
  );
}
