import 'package:flutter/material.dart';
import 'package:school_erp/core/theme/tokens.dart';

/// Hand-authored light ColorScheme (not fromSeed).
const ColorScheme _kLight = ColorScheme(
  brightness: Brightness.light,
  primary: Color(0xFF1F6FEB),
  onPrimary: Color(0xFFFFFFFF),
  primaryContainer: Color(0xFFE3F0FF),
  onPrimaryContainer: Color(0xFF003B7A),
  secondary: Color(0xFF6C757D),
  onSecondary: Color(0xFFFFFFFF),
  secondaryContainer: Color(0xFFE9EBEE),
  onSecondaryContainer: Color(0xFF333F48),
  tertiary: Color(0xFF6D5DF7),
  onTertiary: Color(0xFFFFFFFF),
  tertiaryContainer: Color(0xFFE8E5FF),
  onTertiaryContainer: Color(0xFF3A2B9E),
  error: Color(0xFFD32F2F),
  onError: Color(0xFFFFFFFF),
  errorContainer: Color(0xFFFFEDEB),
  onErrorContainer: Color(0xFF8A0000),
  background: Color(0xFFF5F7FA),
  onBackground: Color(0xFF1A1B1E),
  surface: Color(0xFFFFFFFF),
  onSurface: Color(0xFF1A1B1E),
  surfaceVariant: Color(0xFFE7EBEF),
  onSurfaceVariant: Color(0xFF444A53),
  outline: Color(0xFFB9C0C9),
  outlineVariant: Color(0xFFE1E5E9),
  shadow: Color(0x1A000000),
  scrim: Color(0x4D000000),
  inverseSurface: Color(0xFF2A2B2E),
  onInverseSurface: Color(0xFFF5F7FA),
  inversePrimary: Color(0xFF6FA8FF),
  surfaceTint: Color(0xFF1F6FEB),
);

/// Hand-authored dark ColorScheme.
const ColorScheme _kDark = ColorScheme(
  brightness: Brightness.dark,
  primary: Color(0xFF6FA8FF),
  onPrimary: Color(0xFF002244),
  primaryContainer: Color(0xFF1F6FEB),
  onPrimaryContainer: Color(0xFFD5E9FF),
  secondary: Color(0xFF9AA3AB),
  onSecondary: Color(0xFF1A1B1E),
  secondaryContainer: Color(0xFF333F48),
  onSecondaryContainer: Color(0xFFE9EBEE),
  tertiary: Color(0xFF9387FF),
  onTertiary: Color(0xFF1C1444),
  tertiaryContainer: Color(0xFF4B3CC9),
  onTertiaryContainer: Color(0xFFE8E5FF),
  error: Color(0xFFEF5350),
  onError: Color(0xFF2B0000),
  errorContainer: Color(0xFF6A0000),
  onErrorContainer: Color(0xFFFFEDEB),
  background: Color(0xFF121214),
  onBackground: Color(0xFFF5F7FA),
  surface: Color(0xFF1C1D20),
  onSurface: Color(0xFFF5F7FA),
  surfaceVariant: Color(0xFF2A2B2E),
  onSurfaceVariant: Color(0xFFB9C0C9),
  outline: Color(0xFF444A53),
  outlineVariant: Color(0xFF333F48),
  shadow: Color(0x33000000),
  scrim: Color(0x66000000),
  inverseSurface: Color(0xFFF5F7FA),
  onInverseSurface: Color(0xFF121214),
  inversePrimary: Color(0xFF1F6FEB),
  surfaceTint: Color(0xFF6FA8FF),
);

/// Theme data for the app. Collapses animation to zero under reduced motion.
class AppTheme {
  static ThemeData light(BuildContext context) {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: _kLight,
      scaffoldBackgroundColor: _kLight.background,
      cardTheme: const CardThemeData(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.card,
          side: BorderSide(color: Color(0xFFE1E5E9)),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _kLight.primary,
          foregroundColor: _kLight.onPrimary,
          padding: AppSpacing.buttonPadding,
          shape: RoundedRectangleBorder(borderRadius: AppRadius.button),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: _kLight.primary,
          side: const BorderSide(color: Color(0xFFB9C0C9)),
          padding: AppSpacing.buttonPadding,
          shape: RoundedRectangleBorder(borderRadius: AppRadius.button),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _kLight.surfaceVariant,
        border: OutlineInputBorder(
          borderRadius: AppRadius.input,
          borderSide: const BorderSide(color: Color(0xFFB9C0C9)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.input,
          borderSide: const BorderSide(color: Color(0xFFB9C0C9)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.input,
          borderSide: const BorderSide(color: Color(0xFF1F6FEB)),
        ),
        contentPadding: AppSpacing.inputContentPadding,
      ),
    );
    return base.copyWith(
      pageTransitionsTheme: PageTransitionsTheme(
        builders: {
          TargetPlatform.android: ZoomPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }

  static ThemeData dark(BuildContext context) {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: _kDark,
      scaffoldBackgroundColor: _kDark.background,
      cardTheme: const CardThemeData(
        color: Color(0xFF1C1D20),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.card,
          side: BorderSide(color: Color(0xFF333F48)),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _kDark.primary,
          foregroundColor: _kDark.onPrimary,
          padding: AppSpacing.buttonPadding,
          shape: RoundedRectangleBorder(borderRadius: AppRadius.button),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: _kDark.primary,
          side: const BorderSide(color: Color(0xFF444A53)),
          padding: AppSpacing.buttonPadding,
          shape: RoundedRectangleBorder(borderRadius: AppRadius.button),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _kDark.surfaceVariant,
        border: OutlineInputBorder(
          borderRadius: AppRadius.input,
          borderSide: const BorderSide(color: Color(0xFF444A53)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.input,
          borderSide: const BorderSide(color: Color(0xFF444A53)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.input,
          borderSide: const BorderSide(color: Color(0xFF6FA8FF)),
        ),
        contentPadding: AppSpacing.inputContentPadding,
      ),
    );
    return base.copyWith(
      pageTransitionsTheme: PageTransitionsTheme(
        builders: {
          TargetPlatform.android: ZoomPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }
}

/// Application theme extension resolved via [of]. Semantic slots named by role.
class AppThemeExtension extends ThemeExtension<AppThemeExtension> {
  const AppThemeExtension({
    required this.cardRadius,
    required this.buttonRadius,
    required this.inputRadius,
    required this.defaultDuration,
  });

  final BorderRadius cardRadius;
  final BorderRadius buttonRadius;
  final BorderRadius inputRadius;
  final Duration defaultDuration;

  static AppThemeExtension of(BuildContext context) {
    final ext = Theme.of(context).extension<AppThemeExtension>();
    assert(ext != null, 'AppThemeExtension missing from ThemeData');
    return ext!;
  }

  @override
  AppThemeExtension copyWith({
    BorderRadius? cardRadius,
    BorderRadius? buttonRadius,
    BorderRadius? inputRadius,
    Duration? defaultDuration,
  }) {
    return AppThemeExtension(
      cardRadius: cardRadius ?? this.cardRadius,
      buttonRadius: buttonRadius ?? this.buttonRadius,
      inputRadius: inputRadius ?? this.inputRadius,
      defaultDuration: defaultDuration ?? this.defaultDuration,
    );
  }

  @override
  AppThemeExtension lerp(
    covariant ThemeExtension<AppThemeExtension>? other,
    double t,
  ) {
    if (other is! AppThemeExtension) return this;
    return AppThemeExtension(
      cardRadius: BorderRadius.lerp(cardRadius, other.cardRadius, t)!,
      buttonRadius: BorderRadius.lerp(buttonRadius, other.buttonRadius, t)!,
      inputRadius: BorderRadius.lerp(inputRadius, other.inputRadius, t)!,
      defaultDuration: defaultDuration,
    );
  }
}
