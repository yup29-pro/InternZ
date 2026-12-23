import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Shared color tokens for InternZ! (Mono + Lime dark theme).
abstract final class AppColors {
  static const Color background = Color(0xFF0A0A0A);
  static const Color surface = Color(0xFF171717);
  static const Color surfaceContainer = Color(0xFF1F1F1F);
  static const Color surfaceContainerHigh = Color(0xFF2A2A2A);
  static const Color border = Color(0xFF262626);

  static const Color lime = Color(0xFFC6FF3D);
  static const Color onLime = Color(0xFF0A0A0A);

  /// Reserved strictly for AI and voice features.
  static const Color violet = Color(0xFF7C5CFF);
  static const Color onViolet = Color(0xFF0C0C0C);

  static const Color text = Color(0xFFFAFAFA);
  static const Color muted = Color(0xFFA3A3A3);
  static const Color error = Color(0xFFFF5C5C);
  static const Color success = Color(0xFF8BBA00);
}

/// Shared spacing and radius tokens from Stitch DESIGN.md.
abstract final class AppSpacing {
  static const double gutterXs = 4;
  static const double gutterSm = 8;
  static const double gutterMd = 12;
  static const double gutterLg = 14;
  static const double gutterXl = 14;
  static const double section = 20;
  static const double pageMargin = 16;

  static const double radiusSm = 8;
  static const double radiusDefault = 12;
  static const double radiusMd = 16;
  static const double radiusLg = 20;
  static const double radiusXl = 24;
  static const double radiusFull = 9999;
}

/// Shared typography helpers matching Stitch DESIGN.md.
abstract final class AppTypography {
  static TextStyle displayLgMobile({Color color = AppColors.text}) =>
      GoogleFonts.spaceGrotesk(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        height: 36 / 32,
        letterSpacing: -0.75,
        color: color,
      );

  static TextStyle headlineLg({Color color = AppColors.text}) =>
      GoogleFonts.spaceGrotesk(
        fontSize: 23,
        fontWeight: FontWeight.w700,
        height: 28 / 23,
        letterSpacing: -0.4,
        color: color,
      );

  static TextStyle headlineMd({Color color = AppColors.text}) =>
      GoogleFonts.spaceGrotesk(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        height: 28 / 22,
        letterSpacing: -0.25,
        color: color,
      );

  static TextStyle titleMd({Color color = AppColors.text}) =>
      GoogleFonts.spaceGrotesk(
        fontSize: 15.5,
        fontWeight: FontWeight.w600,
        height: 20 / 15.5,
        letterSpacing: -0.15,
        color: color,
      );

  static TextStyle bodyLg({Color color = AppColors.text}) =>
      GoogleFonts.radioCanadaBig(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 24 / 16,
        color: color,
      );

  static TextStyle bodyMd({Color color = AppColors.text}) =>
      GoogleFonts.radioCanadaBig(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        height: 18 / 13,
        color: color,
      );

  static TextStyle labelLg({Color color = AppColors.text}) =>
      GoogleFonts.radioCanadaBig(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 18 / 14,
        color: color,
      );

  static TextStyle labelSm({Color color = AppColors.muted}) =>
      GoogleFonts.radioCanadaBig(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 16 / 12,
        letterSpacing: 0.25,
        color: color,
      );

  static TextStyle monoMd({Color color = AppColors.text}) =>
      GoogleFonts.spaceMono(
        fontSize: 13,
        fontWeight: FontWeight.w700,
        height: 18 / 13,
        color: color,
      );

  static TextStyle monoSm({Color color = AppColors.muted}) =>
      GoogleFonts.spaceMono(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 14 / 12,
        letterSpacing: 0.25,
        color: color,
      );
}

/// Global dark-only ThemeData for InternZ!.
final ThemeData appTheme = ThemeData(
  brightness: Brightness.dark,
  useMaterial3: true,
  scaffoldBackgroundColor: AppColors.background,
  colorScheme: const ColorScheme.dark(
    primary: AppColors.lime,
    onPrimary: AppColors.onLime,
    secondary: AppColors.violet,
    onSecondary: AppColors.onViolet,
    surface: AppColors.surface,
    onSurface: AppColors.text,
    onSurfaceVariant: AppColors.muted,
    outline: AppColors.border,
    error: AppColors.error,
    onError: AppColors.background,
  ),
  textTheme: GoogleFonts.radioCanadaBigTextTheme(
    ThemeData.dark().textTheme,
  ).apply(
    bodyColor: AppColors.text,
    displayColor: AppColors.text,
  ),
  cardTheme: CardThemeData(
    color: AppColors.surface,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      side: const BorderSide(color: AppColors.border, width: 1),
    ),
  ),
  dividerTheme: const DividerThemeData(
    color: AppColors.border,
    thickness: 1,
  ),
  inputDecorationTheme: const InputDecorationTheme(
    isDense: true,
    contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      minimumSize: const Size(0, 44),
      textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
    ),
  ),
);
