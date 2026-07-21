import 'package:flutter/material.dart';
class Constants {
  // ─── Existing Colors ─────────────────────────────────────────────────────
  static Color greyColor = const Color(0xffE5E7EB);
  static Color redColor = const Color(0xffEF4444); // Error color
  static Color OrangeColor = const Color(0xff0F766E); // Main Primary Color
  static Color whiteColor = Colors.white;
  static Color lightBlueColor = const Color(0xffF0FDFA); // Light Teal
  static Color greyTextColor = const Color(0xff6B7280);

  // ─── Background Colors ───────────────────────────────────────────────────
  static Color pageBackgroundColor = const Color(0xffF8FAFC);

  static Color onboardingBackgroundColor = const Color(0xffFFFFFF);

  static Color splashScreenPageColor = const Color(0xffD1FAE5);

  // ─── Text Colors ─────────────────────────────────────────────────────────
  static Color textPrimaryColor = const Color(0xff111827);

  static Color textSecondaryColor = const Color(0xff6B7280);

  static Color textTertiaryColor = const Color(0xff9CA3AF);

  // ─── Border & Shadow Colors ──────────────────────────────────────────────
  static Color borderColor = const Color(0xffE5E7EB);

  static Color lightBorderColor = const Color(0xffF1F5F9);

  // ─── Images ──────────────────────────────────────────────────────────────
  static String dashboardProfileImg = 'assets/images/profile.png';
  static String mainLogo = 'assets/images/MainLogo.png';
  static String appLogo = 'assets/images/citiGuideIcon.png';
  static String profileName = 'Hello Alex';

  // ─── Dimensions ──────────────────────────────────────────────────────────
  static double buttonBorderRadius = 10;
  static double searchBarButtonHeight = 15;

  // ─── Gradients ───────────────────────────────────────────────────────────
  static LinearGradient orangeGradient = const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: <Color>[
      Color(0xff0F766E),
      Color(0xff14B8A6),
      Color(0xff2DD4BF),
    ],
  );

  static LinearGradient redGradient = const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: <Color>[
      Color(0xff0D9488),
      Color(0xff14B8A6),
      Color(0xff5EEAD4),
    ],
    stops: [0.0, 0.5, 1.0],
  );
}