import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

enum AppThemeMode { light, dark, blue }

@immutable
class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  const AppSemanticColors({required this.success, required this.warning});

  static const fallback = AppSemanticColors(
    success: Color(0xFF2E7D32),
    warning: Color(0xFF8A5A00),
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
  static const _lightBackground = Color(0xFFF5F6F3);
  static const _lightPrimary = Color(0xFF28665F);
  static const _lightText = Color(0xFF202725);
  static const _lightSuccess = Color(0xFF287A56);
  static const _lightWarning = Color(0xFF8A5A00);

  static const _darkBackground = Color(0xFF171A18);
  static const _darkSurface = Color(0xFF222724);
  static const _darkPrimary = Color(0xFFA8C9B0);
  static const _darkText = Color(0xFFF0F3EF);
  static const _darkSuccess = Color(0xFF9AD2AC);
  static const _darkWarning = Color(0xFFE7BD73);

  static const _blueBackground = Color(0xFF101A29);
  static const _blueSurface = Color(0xFF192638);
  static const _bluePrimary = Color(0xFF9BC4D3);
  static const _blueText = Color(0xFFF0F4F7);
  static const _blueSuccess = Color(0xFF8FD1AE);
  static const _blueWarning = Color(0xFFE5C17E);

  static ThemeData forMode(AppThemeMode mode) => switch (mode) {
    AppThemeMode.light => light,
    AppThemeMode.dark => dark,
    AppThemeMode.blue => blue,
  };

  static ThemeData get light => _create(
    colorScheme: const ColorScheme.light(
      primary: _lightPrimary,
      onPrimary: Colors.white,
      primaryContainer: Color(0xFFD5E9E3),
      onPrimaryContainer: Color(0xFF123B35),
      secondary: Color(0xFF536B66),
      onSecondary: Colors.white,
      surface: Colors.white,
      onSurface: _lightText,
      surfaceContainerHighest: _lightBackground,
      onSurfaceVariant: Color(0xFF5E6A66),
      outline: Color(0xFF87938E),
      outlineVariant: Color(0xFFD7DEDA),
      error: Color(0xFFB3261E),
      onError: Colors.white,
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
      onPrimary: Color(0xFF17231B),
      primaryContainer: Color(0xFF304338),
      onPrimaryContainer: Color(0xFFD0E8D5),
      secondary: Color(0xFFB3C4B7),
      onSecondary: Color(0xFF202923),
      surface: _darkSurface,
      onSurface: _darkText,
      surfaceContainerHighest: Color(0xFF303632),
      onSurfaceVariant: Color(0xFFBAC4BD),
      outline: Color(0xFF78837C),
      outlineVariant: Color(0xFF414A44),
      error: Color(0xFFFFB4AB),
      onError: Color(0xFF690005),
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
      onPrimary: Color(0xFF10212B),
      primaryContainer: Color(0xFF284052),
      onPrimaryContainer: Color(0xFFD7ECF5),
      secondary: Color(0xFFB4C7D5),
      onSecondary: Color(0xFF202B35),
      surface: _blueSurface,
      onSurface: _blueText,
      surfaceContainerHighest: Color(0xFF26364A),
      onSurfaceVariant: Color(0xFFB3C0CE),
      outline: Color(0xFF8293A5),
      outlineVariant: Color(0xFF3B4B5F),
      error: Color(0xFFFFB4AB),
      onError: Color(0xFF690005),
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
    final textTheme = baseTextTheme.copyWith(
      titleLarge: baseTextTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w600,
      ),
      titleMedium: baseTextTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
      ),
      titleSmall: baseTextTheme.titleSmall?.copyWith(
        fontWeight: FontWeight.w600,
      ),
      labelLarge: baseTextTheme.labelLarge?.copyWith(
        fontWeight: FontWeight.w600,
      ),
      labelMedium: baseTextTheme.labelMedium?.copyWith(
        fontWeight: FontWeight.w500,
      ),
      labelSmall: baseTextTheme.labelSmall?.copyWith(
        fontWeight: FontWeight.w500,
      ),
    );
    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: background,
      textTheme: textTheme,
      extensions: [semanticColors],
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colorScheme.surfaceContainerHighest,
        selectedColor: colorScheme.primary.withValues(alpha: 0.14),
        disabledColor: colorScheme.surfaceContainerHighest,
        labelStyle: textTheme.labelMedium!,
        secondaryLabelStyle: textTheme.labelMedium!.copyWith(
          color: colorScheme.primary,
        ),
        side: BorderSide.none,
        shape: const StadiumBorder(),
      ),
      drawerTheme: DrawerThemeData(backgroundColor: background),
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
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(48, 48),
          shape: buttonShape,
          textStyle: textTheme.labelLarge,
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
        elevation: 1,
        shape: buttonShape,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: colorScheme.surface,
        indicatorColor: colorScheme.primary.withValues(alpha: 0.16),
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
