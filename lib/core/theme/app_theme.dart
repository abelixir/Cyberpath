import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

enum AppThemeMode { light, dark, blue }

abstract final class AppTheme {
  static const _lightBackground = Color(0xFFF4F4F1);
  static const _lightPrimary = Color(0xFF356B65);
  static const _lightText = Color(0xFF202522);

  static const _darkBackground = Color(0xFF202120);
  static const _darkSurface = Color(0xFF2A2B29);
  static const _darkPrimary = Color(0xFFA8C4AB);
  static const _darkText = Color(0xFFF1F1ED);

  static const _blueBackground = Color(0xFF111A28);
  static const _blueSurface = Color(0xFF1B2737);
  static const _bluePrimary = Color(0xFF91B7C7);
  static const _blueText = Color(0xFFF1F4F5);

  static ThemeData forMode(AppThemeMode mode) => switch (mode) {
    AppThemeMode.light => light,
    AppThemeMode.dark => dark,
    AppThemeMode.blue => blue,
  };

  static ThemeData get light => _create(
    colorScheme: const ColorScheme.light(
      primary: _lightPrimary,
      onPrimary: Colors.white,
      secondary: _lightPrimary,
      onSecondary: Colors.white,
      surface: Colors.white,
      onSurface: _lightText,
      surfaceContainerHighest: _lightBackground,
      onSurfaceVariant: Color(0xFF606A67),
      outline: Color(0xFFD8DEDA),
      error: Color(0xFFB3261E),
      onError: Colors.white,
    ),
    background: _lightBackground,
    bodyColor: _lightText,
    brightness: Brightness.light,
  );

  static ThemeData get dark => _create(
    colorScheme: const ColorScheme.dark(
      primary: _darkPrimary,
      onPrimary: Color(0xFF182019),
      secondary: _darkPrimary,
      onSecondary: Color(0xFF182019),
      surface: _darkSurface,
      onSurface: _darkText,
      surfaceContainerHighest: Color(0xFF383936),
      onSurfaceVariant: Color(0xFFBCBDB8),
      outline: Color(0xFF555651),
      error: Color(0xFFFFB4AB),
      onError: Color(0xFF690005),
    ),
    background: _darkBackground,
    bodyColor: _darkText,
    brightness: Brightness.dark,
  );

  static ThemeData get blue => _create(
    colorScheme: const ColorScheme.dark(
      primary: _bluePrimary,
      onPrimary: Color(0xFF11202A),
      secondary: _bluePrimary,
      onSecondary: Color(0xFF11202A),
      surface: _blueSurface,
      onSurface: _blueText,
      surfaceContainerHighest: Color(0xFF2A3748),
      onSurfaceVariant: Color(0xFFB4C0CC),
      outline: Color(0xFF465365),
      error: Color(0xFFFFB4AB),
      onError: Color(0xFF690005),
    ),
    background: _blueBackground,
    bodyColor: _blueText,
    brightness: Brightness.dark,
  );

  static ThemeData _create({
    required ColorScheme colorScheme,
    required Color background,
    required Color bodyColor,
    required Brightness brightness,
  }) {
    final textTheme = GoogleFonts.interTextTheme(
      brightness == Brightness.dark
          ? ThemeData.dark().textTheme
          : ThemeData.light().textTheme,
    ).apply(bodyColor: bodyColor, displayColor: bodyColor);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: background,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: colorScheme.outline.withValues(alpha: 0.35)),
        ),
      ),
      drawerTheme: DrawerThemeData(backgroundColor: background),
      listTileTheme: ListTileThemeData(
        selectedColor: colorScheme.primary,
        selectedTileColor: colorScheme.primary.withValues(alpha: 0.12),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.outline),
        ),
      ),
    );
  }
}
