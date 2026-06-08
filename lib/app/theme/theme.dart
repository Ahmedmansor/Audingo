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
        iconTheme: IconThemeData(color: AppColors.textPrimary),
        backgroundColor: AppColors.offWhiteLightGrey,
        foregroundColor: AppColors.textPrimary,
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
            displayColor: AppColors.textPrimary,
            bodyColor: AppColors.textPrimary,
            fontFamily: AppFonts.inter,
          ),
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.offWhiteLightGrey,
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      visualDensity: VisualDensity.adaptivePlatformDensity,
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      iconTheme: const IconThemeData(color: AppColors.textPrimary),
      inputDecorationTheme: textFieldDecoration(context),
      progressIndicatorTheme: progressIndicator,
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.white,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.mediumGray,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      cardTheme: CardTheme(
        color: AppColors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        shadowColor: AppColors.darkGrey.withOpacity(0.1),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.offWhiteLightGrey,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      dividerTheme: DividerThemeData(
        color: AppColors.dividerColor,
        thickness: 1,
        space: 1,
      ),
    );

ThemeData darkTheme(BuildContext context) => ThemeData(
      // الحل السحري: بنخليه يبني الـ ColorScheme الغامق برمجياً
      // بناءً على لون الـ primary بتاعك وبدون ما يحتاج لملف جينيريتيد
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.dark,
        surface:
            AppColors.darkGreyDarker, // هيستخدم الـ 0xFF1F1F1F اللي في ملفك
        onSurface: AppColors.white,
      ),
      useMaterial3: true,
      textTheme: Theme.of(context).textTheme.apply(
            displayColor: AppColors.white,
            bodyColor: AppColors.white,
            fontFamily: AppFonts.inter,
          ),
      scaffoldBackgroundColor: AppColors.darkGreyDarker,
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      visualDensity: VisualDensity.adaptivePlatformDensity,
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      iconTheme: const IconThemeData(color: AppColors.white),
      inputDecorationTheme: textFieldDecorationDark(context),
      progressIndicatorTheme: progressIndicator,
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.darkGreyDark,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.mediumGray,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      cardTheme: CardTheme(
        color: AppColors.darkGreyLight,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        shadowColor: AppColors.black.withOpacity(0.3),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.darkGreyDarker,
        foregroundColor: AppColors.white,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),
      dividerTheme: DividerThemeData(
        color: AppColors.darkGreyLight,
        thickness: 1,
        space: 1,
      ),
    );
BoxDecoration containerBoxDecoration(BuildContext context) => BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(5),
      boxShadow: [
        BoxShadow(
          color: AppColors.darkGrey.withOpacity(0.15),
          offset: const Offset(0, 3),
          blurRadius: 10,
        ),
      ],
    );

final borderRadius = BorderRadius.circular(Dimensions.dp8);

InputDecorationTheme textFieldDecoration(BuildContext context) =>
    InputDecorationTheme(
      hintStyle: TextStyle(color: AppColors.mediumGray, fontSize: 13),
      helperStyle: Theme.of(context)
          .textTheme
          .headlineSmall!
          .copyWith(color: AppColors.mediumGray),
      errorMaxLines: 8,
      helperMaxLines: 8,
      contentPadding: const EdgeInsets.all(10),
      counterStyle: const TextStyle(height: double.minPositive),
      border: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: AppColors.borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: AppColors.primary, width: 2),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: AppColors.lightGray),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: AppColors.borderColor),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: AppColors.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: AppColors.error, width: 2),
      ),
      filled: true,
      fillColor: AppColors.white,
    );

InputDecorationTheme textFieldDecorationDark(BuildContext context) =>
    InputDecorationTheme(
      hintStyle: TextStyle(color: AppColors.mediumGray, fontSize: 13),
      helperStyle: Theme.of(context)
          .textTheme
          .headlineSmall!
          .copyWith(color: AppColors.mediumGray),
      errorMaxLines: 8,
      helperMaxLines: 8,
      contentPadding: const EdgeInsets.all(10),
      counterStyle: const TextStyle(height: double.minPositive),
      border: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: AppColors.darkGreyLight),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: AppColors.primary, width: 2),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: AppColors.darkGrey),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: AppColors.darkGreyLight),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: AppColors.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: borderRadius,
        borderSide: BorderSide(color: AppColors.error, width: 2),
      ),
      filled: true,
      fillColor: AppColors.darkGreyLight,
    );

const ProgressIndicatorThemeData progressIndicator = ProgressIndicatorThemeData(
  circularTrackColor: AppColors.lightGray,
  color: AppColors.primary,
);
