import 'package:flutter/material.dart';

/// Spacing and radii used across the app. Read it with `context.spacing`.
@immutable
class AppSpacing extends ThemeExtension<AppSpacing> {
  const AppSpacing({
    this.xxs = 4,
    this.xs = 8,
    this.sm = 12,
    this.md = 16,
    this.lg = 24,
    this.xl = 32,
    this.radius = 16,
    this.radiusSm = 12,
  });

  final double xxs;
  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double radius;
  final double radiusSm;

  @override
  AppSpacing copyWith({
    double? xxs,
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? radius,
    double? radiusSm,
  }) {
    return AppSpacing(
      xxs: xxs ?? this.xxs,
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      radius: radius ?? this.radius,
      radiusSm: radiusSm ?? this.radiusSm,
    );
  }

  @override
  AppSpacing lerp(ThemeExtension<AppSpacing>? other, double t) {
    if (other is! AppSpacing) return this;
    return t < 0.5 ? this : other;
  }
}

/// Semantic colours that do not exist in [ColorScheme].
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.accent,
    required this.onAccent,
    required this.unreadSurface,
    required this.skeleton,
    required this.snackAction,
  });

  /// Strong teal that keeps AA contrast for text and filled pills.
  final Color accent;
  final Color onAccent;

  /// Soft tint behind unread notices.
  final Color unreadSurface;
  final Color skeleton;

  /// Colour of the Retry / Undo action in the snackbar.
  final Color snackAction;

  @override
  AppColors copyWith({
    Color? accent,
    Color? onAccent,
    Color? unreadSurface,
    Color? skeleton,
    Color? snackAction,
  }) {
    return AppColors(
      accent: accent ?? this.accent,
      onAccent: onAccent ?? this.onAccent,
      unreadSurface: unreadSurface ?? this.unreadSurface,
      skeleton: skeleton ?? this.skeleton,
      snackAction: snackAction ?? this.snackAction,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      accent: Color.lerp(accent, other.accent, t)!,
      onAccent: Color.lerp(onAccent, other.onAccent, t)!,
      unreadSurface: Color.lerp(unreadSurface, other.unreadSurface, t)!,
      skeleton: Color.lerp(skeleton, other.skeleton, t)!,
      snackAction: Color.lerp(snackAction, other.snackAction, t)!,
    );
  }
}

/// Light and dark themes built from the suggested palette
/// (#0891B2, #E6F6FA, #0F2530, #E5484D).
abstract final class AppTheme {
  static const _spacing = AppSpacing();

  static const _lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF0891B2),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFE6F6FA),
    onPrimaryContainer: Color(0xFF0B5E73),
    secondary: Color(0xFF0E7490),
    onSecondary: Color(0xFFFFFFFF),
    error: Color(0xFFE5484D),
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFFFDECEC),
    onErrorContainer: Color(0xFF7A1F22),
    surface: Color(0xFFFFFFFF),
    onSurface: Color(0xFF0F2530),
    onSurfaceVariant: Color(0xFF51656F),
    surfaceContainerLow: Color(0xFFF4F8FA),
    surfaceContainer: Color(0xFFEEF3F6),
    surfaceContainerHighest: Color(0xFFE3EBEF),
    outline: Color(0xFF7C939E),
    outlineVariant: Color(0xFFD3E1E8),
    inverseSurface: Color(0xFF0F2530),
    onInverseSurface: Color(0xFFFFFFFF),
    inversePrimary: Color(0xFF67D4E8),
  );

  static const _darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFF2BB8D6),
    onPrimary: Color(0xFF00222A),
    primaryContainer: Color(0xFF12313B),
    onPrimaryContainer: Color(0xFFBFEAF4),
    secondary: Color(0xFF67D4E8),
    onSecondary: Color(0xFF00222A),
    error: Color(0xFFFF6B70),
    onError: Color(0xFF2B0507),
    errorContainer: Color(0xFF3B1517),
    onErrorContainer: Color(0xFFFFD9DA),
    surface: Color(0xFF0C1A21),
    onSurface: Color(0xFFE6F1F5),
    onSurfaceVariant: Color(0xFF9DB3BD),
    surfaceContainerLow: Color(0xFF11232B),
    surfaceContainer: Color(0xFF162A33),
    surfaceContainerHighest: Color(0xFF1F333D),
    outline: Color(0xFF5E7A87),
    outlineVariant: Color(0xFF27414C),
    inverseSurface: Color(0xFFE6F1F5),
    onInverseSurface: Color(0xFF0F2530),
    inversePrimary: Color(0xFF0E7490),
  );

  static const _lightColors = AppColors(
    accent: Color(0xFF0E7490),
    onAccent: Color(0xFFFFFFFF),
    unreadSurface: Color(0xFFF1FAFC),
    skeleton: Color(0xFFDDE5EA),
    snackAction: Color(0xFFFFB454),
  );

  static const _darkColors = AppColors(
    accent: Color(0xFF67D4E8),
    onAccent: Color(0xFF00222A),
    unreadSurface: Color(0xFF102A33),
    skeleton: Color(0xFF223640),
    snackAction: Color(0xFF9A5B00),
  );

  static ThemeData light() => _build(_lightScheme, _lightColors);

  static ThemeData dark() => _build(_darkScheme, _darkColors);

  static ThemeData _build(ColorScheme scheme, AppColors colors) {
    final base = ThemeData(
      useMaterial3: true,
      brightness: scheme.brightness,
      colorScheme: scheme,
    );
    return base.copyWith(
      scaffoldBackgroundColor: scheme.surface,
      textTheme: base.textTheme.apply(
        bodyColor: scheme.onSurface,
        displayColor: scheme.onSurface,
      ),
      extensions: <ThemeExtension<dynamic>>[_spacing, colors],
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colors.accent,
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
          minimumSize: const Size(48, 48),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colors.accent,
          foregroundColor: colors.onAccent,
          minimumSize: const Size(48, 48),
          shape: const StadiumBorder(),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: StadiumBorder(side: BorderSide(color: scheme.outlineVariant)),
        backgroundColor: scheme.surface,
        labelStyle: TextStyle(
          color: colors.accent,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: IconThemeData(color: colors.accent, size: 18),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: TextStyle(color: scheme.onInverseSurface),
        actionTextColor: colors.snackAction,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_spacing.radiusSm),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scheme.surface,
        showDragHandle: true,
      ),
    );
  }
}
