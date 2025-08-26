import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:audingo/app/theme/app_fonts.dart';
import 'package:audingo/app/theme/color_scheme.g.dart';
import 'package:audingo/resources/dimensions.dart';

import 'app_colors.dart';

ThemeData get appTheme => ThemeData.from(
      colorScheme: lightColorScheme,
      useMaterial3: true,
      textTheme: const TextTheme(
        displayLarge: TextStyle(fontFamily: AppFonts.inter),
        displayMedium: TextStyle(fontFamily: AppFonts.inter),
        displaySmall: TextStyle(fontFamily: AppFonts.inter),
        headlineLarge: TextStyle(fontFamily: AppFonts.inter),
        headlineMedium: TextStyle(fontFamily: AppFonts.inter),
        headlineSmall: TextStyle(fontFamily: AppFonts.inter),
        titleMedium: TextStyle(fontFamily: AppFonts.inter),
        titleLarge: TextStyle(fontFamily: AppFonts.inter),
        titleSmall: TextStyle(fontFamily: AppFonts.inter),
        labelLarge: TextStyle(fontFamily: AppFonts.inter),
        labelMedium: TextStyle(fontFamily: AppFonts.inter),
        labelSmall: TextStyle(fontFamily: AppFonts.inter),
        bodyLarge: TextStyle(fontFamily: AppFonts.inter),
        bodyMedium: TextStyle(fontFamily: AppFonts.inter),
        bodySmall: TextStyle(fontFamily: AppFonts.inter),
      ),
    ).copyWith(
      appBarTheme: const AppBarTheme(
        systemOverlayStyle: SystemUiOverlayStyle.light,
        iconTheme: IconThemeData(color: Colors.black), // White back button/icon
      ),
      visualDensity: VisualDensity.adaptivePlatformDensity,
      textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)))),
    );

ThemeData lightTheme(BuildContext context) => ThemeData(
    colorScheme: lightColorScheme,
    textTheme: Theme.of(context).textTheme.apply(
          displayColor: Colors.black,
          bodyColor: Colors.black,
          fontFamily: AppFonts.inter,
        ),
    useMaterial3: true,
    scaffoldBackgroundColor: const Color(0xFFFDF0F9),
    elevatedButtonTheme:
        ElevatedButtonThemeData(style: ElevatedButton.styleFrom()),
    visualDensity: VisualDensity.adaptivePlatformDensity,
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
    ),
    iconTheme: const IconThemeData(color: Colors.black),
    inputDecorationTheme: textFieldDecoration(context),
    progressIndicatorTheme: progressIndicator,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: AppColors.accent2,
      unselectedItemColor: lightColorScheme.outline,
    ));

BoxDecoration containerBoxDecoration(BuildContext context) => BoxDecoration(
      color: Theme.of(context).dialogTheme.backgroundColor,
      borderRadius: BorderRadius.circular(5),
      boxShadow: [
        BoxShadow(
          color: Theme.of(context).hintColor.withValues(alpha: 0.15),
          offset: const Offset(0, 3),
          blurRadius: 10,
        ),
      ],
    );

final borderRadius = BorderRadius.circular(Dimensions.dp8);

InputDecorationTheme textFieldDecoration(BuildContext context) =>
    InputDecorationTheme(
      hintStyle:
          TextStyle(color: lightColorScheme.outlineVariant, fontSize: 13),
      helperStyle: Theme.of(context)
          .textTheme
          .headlineSmall!
          .copyWith(color: lightColorScheme.outlineVariant),
      errorMaxLines: 8,
      helperMaxLines: 8,
      contentPadding: const EdgeInsets.all(10),
      counterStyle: const TextStyle(height: double.minPositive),
      border: OutlineInputBorder(borderRadius: borderRadius),
      focusedBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: lightColorScheme.primary),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: lightColorScheme.outlineVariant),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: lightColorScheme.surfaceContainerHighest),
      ),
    );

const ProgressIndicatorThemeData progressIndicator =
    ProgressIndicatorThemeData(circularTrackColor: Color(0xFFEC5F55));
