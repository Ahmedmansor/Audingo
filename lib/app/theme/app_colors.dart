import 'package:flutter/material.dart' show Color, Colors;

/// please use the [AppColors] with theme or colorSchemes rather than using directly inside the widgets
abstract class AppColors {
  // Primary Color Palette - Orange Theme
  static const primary = Color(0xFFFFA726);
  static const primaryLight = Color(0xFFFFB74D);
  static const primaryLighter = Color(0xFFFFCC80);
  static const primaryLightest = Color(0xFFFFE0B2);
  static const primaryDark = Color(0xFFFF9800);
  static const primaryDarker = Color(0xFFF57C00);
  static const primaryDarkest = Color(0xFFEF6C00);

  // Primary Complementary Colors
  static const primaryAccent = Color(0xFFFF8B00);
  static const primaryVibrant = Color(0xFFFF9200);
  static const primarySoft = Color(0xFFFFE5C2);
  static const primaryPale = Color(0xFFFFF9F1);

  // Essential Base Colors
  static const black = Colors.black;
  static const white = Colors.white;
  static const onPrimary = Colors.white;
  static const textPrimary = Colors.black;

  // Your Color Palette Colors
  static const darkGrey = Color(0xFF333333);
  static const offWhiteLightGrey = Color(0xFFF1F2EB);
  static const mutedRedRose = Color(0xFFBA3B46);
  static const mutedPurpleLavender = Color(0xFFA68BA5);

  // Dark Grey Variations
  static const darkGreyLight = Color(0xFF4A4A4A);
  static const darkGreyLighter = Color(0xFF5C5C5C);
  static const darkGreyDark = Color(0xFF2A2A2A);
  static const darkGreyDarker = Color(0xFF1F1F1F);

  // Off-White Light Grey Variations
  static const offWhiteLightGreyLight = Color(0xFFF4F5F0);
  static const offWhiteLightGreyLighter = Color(0xFFF7F8F3);
  static const offWhiteLightGreyDark = Color(0xFFE8E9E2);
  static const offWhiteLightGreyDarker = Color(0xFFDFE0D9);

  // Muted Red Rose Variations
  static const mutedRedRoseLight = Color(0xFFC54B56);
  static const mutedRedRoseLighter = Color(0xFFD05B66);
  static const mutedRedRoseDark = Color(0xFFA52B36);
  static const mutedRedRoseDarker = Color(0xFF901B26);
  static const mutedRedRoseSoft = Color(0xFFE8C4C7);
  static const mutedRedRosePale = Color(0xFFF2E6E7);

  // Muted Purple Lavender Variations
  static const mutedPurpleLavenderLight = Color(0xFFB59BB4);
  static const mutedPurpleLavenderLighter = Color(0xFFC4ABC3);
  static const mutedPurpleLavenderDark = Color(0xFF977B96);
  static const mutedPurpleLavenderDarker = Color(0xFF886B87);
  static const mutedPurpleLavenderSoft = Color(0xFFE8E0E8);
  static const mutedPurpleLavenderPale = Color(0xFFF2EEF2);

  // Gray Scale for Light/Dark Themes
  static const cloudGray = Color(0xffF1F1F1);
  static const lightGray = Color(0xffE9E9E9);
  static const mediumGray = Color(0xff878787);
  static const darkGray = Color(0xff737373);
  static const charcoalGray = Color(0xff6A6A6A);
  static const slateGray = Color(0xff7A8192);
  static const mutedCharcoal = Color(0xff72777F);
  static const richBlack = Color(0xff010C31);
  static const headerBackgroundColor = Color(0xff020815);

  // Light Theme Colors (Using your palette variations)
  static const paleLavenderBlue =
      Color(0xFFF2EEF2); // Based on mutedPurpleLavender
  static const gentleGrayLavender =
      Color(0xFFF4F5F0); // Based on offWhiteLightGrey
  static const whisperGray = Color(0xFFF7F8F3); // Based on offWhiteLightGrey
  static const softSkyBlue = Color(0xFFE8E0E8); // Based on mutedPurpleLavender
  static const paleSkyBlue = Color(0xFFF2EEF2); // Based on mutedPurpleLavender
  static const lightGrayishBlue =
      Color(0xFFF4F5F0); // Based on offWhiteLightGrey
  static const platinumGray = Color(0xFFE8E9E2); // Based on offWhiteLightGrey
  static const paleLavenderGray =
      Color(0xFFE8E0E8); // Based on mutedPurpleLavender
  static const lightSilverGray =
      Color(0xFFDFE0D9); // Based on offWhiteLightGrey
  static const softIvory = Color(0xFFFFF9F1); // Based on primaryPale
  static const pearlCream = Color(0xFFFFF9F1); // Based on primaryPale
  static const almondWhite = Color(0xFFF0ECE7); // Based on offWhiteLightGrey
  static const sessionCardBackground =
      Color(0xFFF4F5F0); // Based on offWhiteLightGrey
  static const iceBlue = Color(0xFFF7F8F3); // Based on offWhiteLightGrey
  static const whiteSmoke = Color(0xFFF5F5F5);
  static const greyForText3 = Color(0xFFFAFAFA);

  // Dark Theme Colors (Using your palette variations)
  static const charcoalBlue = Color(0xFF2A2A2A); // Based on darkGrey
  static const deepRoyalBlue = Color(0xFF1F1F1F); // Based on darkGrey
  static const azureBlue = Color(0xFF4A4A4A); // Based on darkGrey
  static const royalBlue = Color(0xFF5C5C5C); // Based on darkGrey

  // Accent Colors
  static const successColorBg = Color(0xff68B866);
  static const errorColorBg = Color(0xFFBA3B46); // Using your mutedRedRose
  static const error = Color(0xFFBA3B46); // Using your mutedRedRose
  static const cancelDelete =
      Color(0xFF901B26); // Using your mutedRedRoseDarker

  // Divider Colors (Keep as requested)
  static const dividerColor = Color(0xffEAEAEA);
  static const verticalDividerColor = Color(0xffD3D3D3);

  // Text Colors
  static const textSecondary = Color(0xff878787);
  static const greyForText = Color(0xff6A6A6A);
  static const greyForSmallText = Color(0xff807F7F);
  static const subhead = Color.fromRGBO(128, 127, 127, 1);

  // Border and Outline Colors
  static const borderColor = Color(0xff9A9A9A);
  static const checkBoxOutline = Color(0xffCAC4D0);
  static const outline = Color.fromRGBO(122, 129, 146, 1);
  static const disabledBorder = Color(0x337A8192);

  // Navigation and UI Colors
  static const navBarBackgroundGray = Color(0xFF4A4A4A); // Based on darkGrey
  static const shadeOfBlue = Color(0xFF5C5C5C); // Based on darkGrey
  static const shadeGray = Color(0xFF4A4A4A); // Based on darkGrey

  // Utility Colors
  static const translucentLightGray = Color(0x61D6D6D6);
  static const softRose = Color(0xFFF2E6E7); // Based on mutedRedRosePale
  static const softMint = Color(0xFFE8E0E8); // Based on mutedPurpleLavenderSoft
  static const paleSlateGray = Color(0xFFBEBDBD);
  static const silverGray = Color(0xFFC3C3C3);

  // Audio by Level Custom Dark Colors
  static const audioByLevelGradientStart = Color(0xFF5D2400); // Dark glowing orange-brown
  static const audioByLevelGradientEnd = Color(0xFF141414);   // Dark grey-black
  static const audioByLevelShadow = Color(0x33000000);        // Subtle dark shadow

  // Semantic UI Theme Aliases
  static const darkThemeBg = Color(0xFF1F1F1F);
  static const darkThemeSurface = Color(0xFF2A2A2A);
  static const darkThemeSecondary = Color(0xFF333333);
  static const darkThemeBorder = Color(0xFF4A4A4A);
  static const lightThemeBg = Color(0xFFF7F8F3);
  static const textGrey = Color(0xFF878787);
  static const successColor = Color(0xFF68B866);
  static const errorColor = Color(0xFFBA3B46);
}


