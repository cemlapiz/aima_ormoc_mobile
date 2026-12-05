import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

/// Paired colors and geometry for the request's prominent need summary.
@immutable
final class RequestDetailTheme extends ThemeExtension<RequestDetailTheme> {
  const RequestDetailTheme({
    required this.background,
    required this.foreground,
    required this.pattern,
    required this.bloodGroupSurface,
    required this.onBloodGroupSurface,
  });

  /// Every color comes from the app's ColorScheme, never from a literal.
  factory RequestDetailTheme.fromScheme(
    M3EColorScheme colors, {
    required bool isDark,
  }) => RequestDetailTheme(
    background: isDark ? colors.primaryContainer : colors.onPrimaryContainer,
    foreground: isDark ? colors.onPrimaryContainer : colors.onPrimary,
    pattern: (isDark ? colors.onPrimary : colors.primary).withValues(
      alpha: .20,
    ),
    bloodGroupSurface: isDark ? colors.primary : colors.primaryContainer,
    onBloodGroupSurface: isDark ? colors.onPrimary : colors.onPrimaryContainer,
  );

  final Color background;
  final Color foreground;
  final Color pattern;
  final Color bloodGroupSurface;
  final Color onBloodGroupSurface;

  /// Shares the title size and Material emphasis across request details.
  TextStyle? emphasizedTitle(M3EThemeData theme) =>
      theme.typography.emphasized.titleLarge.copyWith(
        color: theme.colorScheme.onSurface,
      );

  EdgeInsetsGeometry get heroPadding =>
      const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 12);
  EdgeInsetsGeometry get bloodGroupPadding => const EdgeInsets.all(8);
  double get maxContentWidth => 760;
  double get bloodGroupExtent => 128;

  /// Keeps the guidance sheet's inline icons compact.
  double get iconSmall => 18;

  /// Requires the app composition root to install these tokens in both themes.
  static RequestDetailTheme of(BuildContext context) {
    final theme = Theme.of(context).extension<RequestDetailTheme>();
    assert(theme != null, 'Install RequestDetailTheme in buildMaterialTheme.');
    return theme!;
  }

  @override
  RequestDetailTheme copyWith({
    Color? background,
    Color? foreground,
    Color? pattern,
    Color? bloodGroupSurface,
    Color? onBloodGroupSurface,
  }) => RequestDetailTheme(
    background: background ?? this.background,
    foreground: foreground ?? this.foreground,
    pattern: pattern ?? this.pattern,
    bloodGroupSurface: bloodGroupSurface ?? this.bloodGroupSurface,
    onBloodGroupSurface: onBloodGroupSurface ?? this.onBloodGroupSurface,
  );

  @override
  RequestDetailTheme lerp(RequestDetailTheme? other, double t) {
    if (other == null) return this;
    return RequestDetailTheme(
      background: Color.lerp(background, other.background, t)!,
      foreground: Color.lerp(foreground, other.foreground, t)!,
      pattern: Color.lerp(pattern, other.pattern, t)!,
      bloodGroupSurface: Color.lerp(
        bloodGroupSurface,
        other.bloodGroupSurface,
        t,
      )!,
      onBloodGroupSurface: Color.lerp(
        onBloodGroupSurface,
        other.onBloodGroupSurface,
        t,
      )!,
    );
  }
}
