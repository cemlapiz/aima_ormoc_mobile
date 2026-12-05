import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../theme/home_card_theme.dart';
import '../../theme/request_detail_theme.dart';

const appSeedColor = Color.fromRGBO(184, 16, 48, 1);

/// Every bottom sheet paints its container on the base surface.
M3EThemeData _sheetSurface(M3EThemeData theme) => theme.copyWith(
  bottomSheetTheme: theme.bottomSheetTheme.copyWith(
    colors: M3EBottomSheetColors(
      containerColor: theme.colorScheme.surface,
    ),
  ),
);

final _lightTheme = _sheetSurface(
  M3EThemeData.light(seedColor: appSeedColor),
);
final _darkTheme = _sheetSurface(M3EThemeData.dark(seedColor: appSeedColor));

M3EThemeData buildAppTheme({bool isDark = false}) =>
    isDark ? _darkTheme : _lightTheme;

/// Installs card tokens in both Material themes while retaining the M3E theme.
ThemeData buildMaterialTheme({bool isDark = false}) {
  final theme = buildAppTheme(isDark: isDark);
  final cards = isDark ? HomeCardTheme.dark : HomeCardTheme.light;
  return theme.toThemeData().copyWith(
    appBarTheme: AppBarTheme(
      backgroundColor: theme.colorScheme.surfaceContainerLowest,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: theme.colorScheme.surface,
    ),
    extensions: [
      cards.copyWith(facilitySurface: theme.colorScheme.surface),
      RequestDetailTheme.fromScheme(theme.colorScheme, isDark: isDark),
    ],
  );
}

/// Foregrounds are explicit because the light header reverses container roles.
class HomeHeaderColors {
  HomeHeaderColors.of(BuildContext context)
    : this.fromTheme(M3ETheme.of(context));

  HomeHeaderColors.fromTheme(M3EThemeData theme) {
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    background = isDark ? colors.primaryContainer : colors.onPrimaryContainer;
    pattern = (isDark ? colors.onPrimary : colors.primary).withValues(
      alpha: .20,
    );
    foreground = isDark ? colors.onPrimaryContainer : colors.primaryContainer;
    lightForeground = isDark ? colors.onSurface : colors.onPrimary;
    supportingText = isDark
        ? colors.onSurfaceVariant
        : colors.onInverseSurface;
    bannerBackground = isDark ? colors.onPrimary : colors.primary;
    bannerForeground = isDark ? colors.primary : colors.onPrimary;
  }

  late final Color background;
  late final Color pattern;
  late final Color foreground;
  late final Color lightForeground;
  late final Color supportingText;
  late final Color bannerBackground;
  late final Color bannerForeground;
}

/// Color aliases for screens that have not yet moved to Theme.of(context).
class AppColors {
  static const primaryRed = appSeedColor;

  static ColorScheme getColorScheme({required bool isDark}) =>
      buildAppTheme(isDark: isDark).colorScheme.toColorScheme();

  static Color bg(bool isDark) =>
      getColorScheme(isDark: isDark).surfaceContainerLowest;

  static Color card(bool isDark) =>
      getColorScheme(isDark: isDark).surfaceContainerLow;

  static Color border(bool isDark) =>
      getColorScheme(isDark: isDark).outlineVariant;

  static Color text(bool isDark) => getColorScheme(isDark: isDark).onSurface;

  static Color textSecondary(bool isDark) =>
      getColorScheme(isDark: isDark).onSurfaceVariant;

  static Color softRed(bool isDark) =>
      getColorScheme(isDark: isDark).primaryContainer;

  static Color badgeTextRed(bool isDark) =>
      getColorScheme(isDark: isDark).onPrimaryContainer;
}
