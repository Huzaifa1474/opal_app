import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Centralised colour palette + typography for the Opal clone.
/// Every screen consumes these tokens so the look stays consistent.
class AppTheme {
  AppTheme._();

  // ── Core palette ────────────────────────────────────────────────
  static const Color background = Color(0xFF000000);
  static const Color surfaceDark = Color(0xFF1A1A1A);
  static const Color surfaceMid = Color(0xFF222222);
  static const Color surfaceLight = Color(0xFF333333);

  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFCCCCCC);
  static const Color textTertiary = Color(0xFF888888);
  static const Color textFaint = Color(0xFF666666);

  static const Color accentBlue = Color(0xFF0099FF);
  static const Color accentGreen = Color(0xFFA8E6CF);
  static const Color accentGreenStrong = Color(0xFF4CAF50);
  static const Color accentPink = Color(0xFFFF3B6B);
  static const Color accentRed = Color(0xFFFF453A);
  static const Color accentYellow = Color(0xFFFFD60A);
  static const Color accentGold = Color(0xFFFFC75A);

  // ── Text styles ─────────────────────────────────────────────────
  static ThemeData darkTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.dark(
        primary: textPrimary,
        secondary: accentGreen,
        surface: background,
      ),
      textTheme: GoogleFonts.interTextTheme(
        const TextTheme(
          displayLarge: TextStyle(color: textPrimary),
          displayMedium: TextStyle(color: textPrimary),
          headlineLarge: TextStyle(color: textPrimary),
          headlineMedium: TextStyle(color: textPrimary),
          titleLarge: TextStyle(color: textPrimary),
          bodyLarge: TextStyle(color: textPrimary),
          bodyMedium: TextStyle(color: textSecondary),
        ),
      ),
    );
  }

  // Convenience text styles used across the screens.
  static TextStyle display = GoogleFonts.inter(
    color: textPrimary,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 1.15,
  );

  static TextStyle headline = GoogleFonts.inter(
    color: textPrimary,
    fontSize: 26,
    fontWeight: FontWeight.w700,
    height: 1.2,
  );

  static TextStyle title = GoogleFonts.inter(
    color: textPrimary,
    fontSize: 20,
    fontWeight: FontWeight.w600,
  );

  static TextStyle body = GoogleFonts.inter(
    color: textSecondary,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.4,
  );

  static TextStyle caption = GoogleFonts.inter(
    color: textTertiary,
    fontSize: 13,
    fontWeight: FontWeight.w400,
  );

  static TextStyle button = GoogleFonts.inter(
    color: Colors.black,
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );

  static TextStyle serif = GoogleFonts.playfairDisplay(
    color: textPrimary,
    fontWeight: FontWeight.w600,
  );
}
