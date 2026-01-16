import 'package:flutter/material.dart';
import 'package:view_email/values/colors.dart';
import 'package:view_email/values/constants.dart';

abstract class AppStyles {
  static ThemeData themeData = ThemeData(
    splashFactory: InkRipple.splashFactory,
    visualDensity: VisualDensity.adaptivePlatformDensity,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightGrey,
    fontFamily: 'SofiaPro',
    cardTheme: CardThemeData(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.twelveDimens),
      ),
    ),
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        TargetPlatform.android: CupertinoPageTransitionsBuilder(),
      },
    ),
  );

  static ThemeData darkThemeData = ThemeData(
    splashFactory: InkRipple.splashFactory,
    visualDensity: VisualDensity.adaptivePlatformDensity,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.lightGreyDark,
    fontFamily: 'SofiaPro',
    cardTheme: CardThemeData(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.twelveDimens),
      ),
    ),
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        TargetPlatform.android: CupertinoPageTransitionsBuilder(),
      },
    ),
  );

  static const TextStyle title = TextStyle(
    fontSize: AppConstants.eighteenDimens,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle label = TextStyle(
    fontSize: AppConstants.twelveDimens,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle body = TextStyle(
    fontSize: AppConstants.forteenDimens,
    height: 1.4,
  );

  static const TextStyle monoSmall = TextStyle(
    fontSize: AppConstants.twelveDimens,
    fontFamily: 'monospace',
  );
}
