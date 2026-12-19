// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Strict visual design tokens for Milkar.
abstract final class MilkarColors {
  static const Color background = Color(0xFFF7F8FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFE8ECF1);
  static const Color textPrimary = Color(0xFF16202A);
  static const Color textSecondary = Color(0xFF667085);
  static const Color primary = Color(0xFF0F766E);
  static const Color mint = Color(0xFFE6F4F1);
  static const Color warning = Color(0xFFD97706);
  static const Color sos = Color(0xFFDC2626);
  static const Color disabledSurface = Color(0xFFF0F2F5);
  static const Color disabledText = Color(0xFF98A2B3);
}

/// Calm, uncluttered light theme for Milkar.
abstract final class MilkarTheme {
  static ThemeData get light {
    final baseTextTheme = GoogleFonts.plusJakartaSansTextTheme().apply(
      bodyColor: MilkarColors.textPrimary,
      displayColor: MilkarColors.textPrimary,
    );
    final textTheme = baseTextTheme.copyWith(
      headlineSmall: baseTextTheme.headlineSmall?.copyWith(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.4,
        color: MilkarColors.textPrimary,
        height: 1.25,
      ),
      titleLarge: baseTextTheme.titleLarge?.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.25,
        color: MilkarColors.textPrimary,
      ),
      titleMedium: baseTextTheme.titleMedium?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.15,
        color: MilkarColors.textPrimary,
      ),
      titleSmall: baseTextTheme.titleSmall?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: MilkarColors.textPrimary,
      ),
      bodyMedium: baseTextTheme.bodyMedium?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: MilkarColors.textSecondary,
        height: 1.45,
      ),
      bodySmall: baseTextTheme.bodySmall?.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: MilkarColors.textSecondary,
      ),
      labelLarge: baseTextTheme.labelLarge?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.1,
      ),
    );

    final colorScheme = const ColorScheme.light(
      primary: MilkarColors.primary,
      onPrimary: Colors.white,
      primaryContainer: MilkarColors.mint,
      onPrimaryContainer: MilkarColors.primary,
      surface: MilkarColors.surface,
      onSurface: MilkarColors.textPrimary,
      onSurfaceVariant: MilkarColors.textSecondary,
      outline: MilkarColors.border,
      outlineVariant: MilkarColors.border,
      secondary: MilkarColors.primary,
      onSecondary: Colors.white,
      error: MilkarColors.warning,
      onError: Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: MilkarColors.background,
      colorScheme: colorScheme,
      textTheme: textTheme,
      splashFactory: InkRipple.splashFactory,
      appBarTheme: const AppBarTheme(
        backgroundColor: MilkarColors.background,
        foregroundColor: MilkarColors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
      ),
      dividerColor: MilkarColors.border,
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: MilkarColors.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 70,
        indicatorColor: MilkarColors.mint,
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(
              color: MilkarColors.primary,
              size: 22,
            );
          }
          return const IconThemeData(
            color: MilkarColors.textSecondary,
            size: 22,
          );
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return GoogleFonts.plusJakartaSans(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected
                ? MilkarColors.primary
                : MilkarColors.textSecondary,
          );
        }),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: MilkarColors.primary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: MilkarColors.disabledSurface,
          disabledForegroundColor: MilkarColors.disabledText,
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: MilkarColors.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
    );
  }
}
