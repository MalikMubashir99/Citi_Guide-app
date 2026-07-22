import 'package:flutter/material.dart';

class Constants {
  // ─── Primary Colors (New Theme) ──────────────────────────────────────────
  static const Color primaryColor = Color(0xFF2D3436); // Dark Slate
  static const Color secondaryColor = Color(0xFF0984E3); // Royal Blue
  static const Color accentColor = Color(0xFF00CEC9); // Teal
  static const Color backgroundColor = Color(0xFFFFFFFF); // White
  
  // ─── Text Colors ─────────────────────────────────────────────────────────
  static const Color textPrimaryColor = Color(0xFF2D3436); // Dark Slate
  static const Color textSecondaryColor = Color(0xFF636E72); // Gray
  static const Color textTertiaryColor = Color(0xFFB2BEC3); // Light Gray
  static const Color textWhiteColor = Color(0xFFFFFFFF); // White

  // ─── Background Colors ───────────────────────────────────────────────────
  static const Color pageBackgroundColor = Color(0xFFF5F6FA); // Light Gray
  static const Color onboardingBackgroundColor = Color(0xFFFFFFFF); // White
  static const Color splashScreenPageColor = Color(0xFFF0F4F8); // Light Blue Gray
  static const Color cardBackgroundColor = Color(0xFFFFFFFF); // White

  // ─── Button Colors ──────────────────────────────────────────────────────
  static const Color buttonPrimaryColor = Color(0xFF0984E3); // Royal Blue
  static const Color buttonSecondaryColor = Color(0xFF00CEC9); // Teal
  static const Color buttonTextColor = Color(0xFFFFFFFF); // White

  // ─── Existing Colors (Kept for backward compatibility) ────────────────
  static Color greyColor = const Color(0xffE5E7EB);
  static Color redColor = const Color(0xffEF4444); // Error color
  static Color OrangeColor = const Color(0xff0F766E); // Legacy - Keep for compatibility
  static Color whiteColor = Colors.white;
  static Color lightBlueColor = const Color(0xffF0FDFA); // Legacy
  static Color greyTextColor = const Color(0xff6B7280);

  // ─── Border & Shadow Colors ──────────────────────────────────────────────
  static const Color borderColor = Color(0xFFE5E7EB);
  static const Color lightBorderColor = Color(0xFFF1F5F9);
  static const Color shadowColor = Color(0x1A000000); // Black with 10% opacity

  // ─── Images ──────────────────────────────────────────────────────────────
  static String dashboardProfileImg = 'assets/images/profile2.png';
  static String mainLogo = 'assets/images/MainLogo.png';
  static String appLogo = 'assets/images/citiGuideIcon.png';
  static String profileName = 'Hello User';

  // ─── Dimensions ──────────────────────────────────────────────────────────
  static double buttonBorderRadius = 12;
  static double searchBarButtonHeight = 15;
  static double cardBorderRadius = 16;
  static double defaultPadding = 16;

  // ─── Gradients ───────────────────────────────────────────────────────────
  
  // Primary Gradient: Dark Slate to Royal Blue
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: <Color>[
      Color(0xFF2D3436), // Dark Slate
      Color(0xFF0984E3), // Royal Blue
    ],
  );

  // Secondary Gradient: Teal to Royal Blue
  static const LinearGradient secondaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: <Color>[
      Color(0xFF00CEC9), // Teal
      Color(0xFF0984E3), // Royal Blue
    ],
  );

  // Accent Gradient: Teal to Dark Slate
  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: <Color>[
      Color(0xFF00CEC9), // Teal
      Color(0xFF2D3436), // Dark Slate
    ],
  );

  // Button Gradient: Royal Blue to Teal
  static const LinearGradient buttonGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: <Color>[
      Color(0xFF0984E3), // Royal Blue
      Color(0xFF00CEC9), // Teal
    ],
  );

  // ─── Legacy Gradients (Keep for compatibility) ──────────────────────────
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

  // ─── New Theme Extension Methods ──────────────────────────────────────
  
  /// Get theme data for MaterialApp
  static ThemeData get themeData => ThemeData(
    primaryColor: primaryColor,
    scaffoldBackgroundColor: backgroundColor,
    colorScheme: const ColorScheme.light(
      primary: primaryColor,
      secondary: secondaryColor,
      tertiary: accentColor,
      background: backgroundColor,
      surface: backgroundColor,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onBackground: textPrimaryColor,
      onSurface: textPrimaryColor,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: backgroundColor,
      foregroundColor: primaryColor,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: Color(0xFF2D3436),
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: secondaryColor,
        foregroundColor: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(buttonBorderRadius),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 14,
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: secondaryColor,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.grey.shade50,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF0984E3), width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFEF4444)),
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),
    ),
    // ✅ FIXED: CardThemeData instead of CardTheme
    cardTheme: CardThemeData(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(cardBorderRadius),
      ),
      color: Colors.white,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: Color(0xFF0984E3),
      unselectedItemColor: Color(0xFFB2BEC3),
      elevation: 8,
    ),
  );
}