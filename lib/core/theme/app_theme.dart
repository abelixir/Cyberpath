import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

enum AppThemeMode { light, dark, blue }

@immutable
class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  const AppSemanticColors({required this.success, required this.warning});

  static const fallback = AppSemanticColors(
    success: Color(0xFF15803D),
    warning: Color(0xFF92400E),
  );

  final Color success;
  final Color warning;

  static AppSemanticColors of(BuildContext context) =>
      Theme.of(context).extension<AppSemanticColors>() ?? fallback;

  @override
  AppSemanticColors copyWith({Color? success, Color? warning}) =>
      AppSemanticColors(
        success: success ?? this.success,
        warning: warning ?? this.warning,
      );

  @override
  AppSemanticColors lerp(
    covariant ThemeExtension<AppSemanticColors>? other,
    double t,
  ) {
    if (other is! AppSemanticColors) return this;
    return AppSemanticColors(
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
    );
  }
}

abstract final class AppTheme {
  static const _lightBackground = Color(0xFFF7F8FA);
  static const _lightPrimary = Color(0xFF0F766E);
  static const _lightSuccess = Color(0xFF15803D);
  static const _lightWarning = Color(0xFF92400E);

  static const _darkBackground = Color(0xFF111418);
  static const _darkSurface = Color(0xFF1A1F25);
  static const _darkPrimary = Color(0xFF5FC9BC);
  static const _darkSuccess = Color(0xFF5FD38D);
  static const _darkWarning = Color(0xFFF0B84E);

  static const _blueBackground = Color(0xFF0B1626);
  static const _blueSurface = Color(0xFF122238);
  static const _bluePrimary = Color(0xFF6FB1E8);
  static const _blueSuccess = Color(0xFF6FD3A0);
  static const _blueWarning = Color(0xFFEBC070);

  static ThemeData forMode(AppThemeMode mode) => switch (mode) {
    AppThemeMode.light => light,
    AppThemeMode.dark => dark,
    AppThemeMode.blue => blue,
  };

  static ThemeData get light => _create(
    colorScheme: const ColorScheme.light(
      primary: _lightPrimary,
      onPrimary: Color(0xFFFFFFFF),
      primaryContainer: Color(0xFFCCE9E4),
      onPrimaryContainer: Color(0xFF0B3B36),
      secondary: Color(0xFF475569),
      onSecondary: Color(0xFFFFFFFF),
      surface: Color(0xFFFFFFFF),
      onSurface: Color(0xFF0F172A),
      surfaceContainerHighest: Color(0xFFEEF1F5),
      onSurfaceVariant: Color(0xFF475569),
      outline: Color(0xFF94A3B8),
      outlineVariant: Color(0xFFE2E8F0),
      error: Color(0xFFB42318),
      onError: Color(0xFFFFFFFF),
    ),
    background: _lightBackground,
    semanticColors: const AppSemanticColors(
      success: _lightSuccess,
      warning: _lightWarning,
    ),
    brightness: Brightness.light,
  );

  static ThemeData get dark => _create(
    colorScheme: const ColorScheme.dark(
      primary: _darkPrimary,
      onPrimary: Color(0xFF04201D),
      primaryContainer: Color(0xFF134E48),
      onPrimaryContainer: Color(0xFFCFF3EE),
      secondary: Color(0xFFA3AEBB),
      onSecondary: Color(0xFF111418),
      surface: _darkSurface,
      onSurface: Color(0xFFE6EAEF),
      surfaceContainerHighest: Color(0xFF232A32),
      onSurfaceVariant: Color(0xFFA3AEBB),
      outline: Color(0xFF6B7785),
      outlineVariant: Color(0xFF2E3740),
      error: Color(0xFFF2807A),
      onError: Color(0xFF3B0907),
    ),
    background: _darkBackground,
    semanticColors: const AppSemanticColors(
      success: _darkSuccess,
      warning: _darkWarning,
    ),
    brightness: Brightness.dark,
  );

  static ThemeData get blue => _create(
    colorScheme: const ColorScheme.dark(
      primary: _bluePrimary,
      onPrimary: Color(0xFF06223B),
      primaryContainer: Color(0xFF1D4067),
      onPrimaryContainer: Color(0xFFD6E9FA),
      secondary: Color(0xFF9FB3C8),
      onSecondary: Color(0xFF0B1626),
      surface: _blueSurface,
      onSurface: Color(0xFFEAF1F8),
      surfaceContainerHighest: Color(0xFF1A2E4A),
      onSurfaceVariant: Color(0xFF9FB3C8),
      outline: Color(0xFF6A819A),
      outlineVariant: Color(0xFF26405E),
      error: Color(0xFFF2807A),
      onError: Color(0xFF3B0907),
    ),
    background: _blueBackground,
    semanticColors: const AppSemanticColors(
      success: _blueSuccess,
      warning: _blueWarning,
    ),
    brightness: Brightness.dark,
  );

  static ThemeData _create({
    required ColorScheme colorScheme,
    required Color background,
    required AppSemanticColors semanticColors,
    required Brightness brightness,
  }) {
    final baseTextTheme =
        GoogleFonts.interTextTheme(
          brightness == Brightness.dark
              ? ThemeData.dark().textTheme
              : ThemeData.light().textTheme,
        ).apply(
          bodyColor: colorScheme.onSurface,
          displayColor: colorScheme.onSurface,
        );
    final headline = baseTextTheme.headlineSmall?.copyWith(
      fontSize: 24,
      height: 1.25,
      fontWeight: FontWeight.w700,
    );
    final title = baseTextTheme.titleMedium?.copyWith(
      fontSize: 18,
      height: 1.3,
      fontWeight: FontWeight.w600,
    );
    final body = baseTextTheme.bodyMedium?.copyWith(
      fontSize: 15,
      height: 1.5,
      fontWeight: FontWeight.w400,
    );
    final label = baseTextTheme.labelMedium?.copyWith(
      fontSize: 12,
      height: 1.3,
      fontWeight: FontWeight.w600,
    );
    final textTheme = baseTextTheme.copyWith(
      displayLarge: headline,
      displayMedium: headline,
      displaySmall: headline,
      headlineLarge: headline,
      headlineMedium: headline,
      headlineSmall: headline,
      titleLarge: title,
      titleMedium: title,
      titleSmall: title,
      bodyLarge: body,
      bodyMedium: body,
      bodySmall: body,
      labelLarge: label,
      labelMedium: label,
      labelSmall: label,
    );
    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: background,
      textTheme: textTheme,
      extensions: [semanticColors],
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colorScheme.surfaceContainerHighest,
        selectedColor: colorScheme.primary.withValues(alpha: 0.12),
        disabledColor: colorScheme.surfaceContainerHighest,
        labelStyle: textTheme.labelMedium!,
        secondaryLabelStyle: textTheme.labelMedium!.copyWith(
          color: colorScheme.primary,
        ),
        side: BorderSide.none,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      drawerTheme: DrawerThemeData(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      listTileTheme: ListTileThemeData(
        selectedColor: colorScheme.primary,
        selectedTileColor: colorScheme.primary.withValues(alpha: 0.12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(48, 48),
          shape: buttonShape,
          textStyle: textTheme.labelLarge,
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(48, 48),
          shape: buttonShape,
          side: BorderSide(color: colorScheme.outline),
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(48, 48),
          shape: buttonShape,
          textStyle: textTheme.labelLarge,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        elevation: 0,
        focusElevation: 0,
        hoverElevation: 0,
        highlightElevation: 0,
        shape: buttonShape,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colorScheme.surface,
        indicatorColor: colorScheme.primary.withValues(alpha: 0.12),
        labelTextStyle: WidgetStatePropertyAll(textTheme.labelSmall!),
      ),
      dividerTheme: DividerThemeData(
        color: colorScheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: colorScheme.inverseSurface,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: colorScheme.onInverseSurface,
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: colorScheme.primary,
        linearTrackColor: colorScheme.surfaceContainerHighest,
      ),
    );
  }
}
