import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

/// A facility as its mark (B99): its uploaded logo in the facility's shape, or its initials when it has no logo or the
/// file will not load, never a broken image. A facility with neither (the offline demo's) keeps a hospital icon.
///
/// The initials come from the server, which makes them from the facility's name, so the web and the app draw the same.
final class FacilityLogo extends StatelessWidget {
  const FacilityLogo({
    super.key,
    required this.shape,
    required this.extent,
    required this.logoUrl,
    this.initials = '',
  });

  final M3EShapeKind shape;
  final double extent;
  final String? logoUrl;
  final String initials;

  @override
  Widget build(BuildContext context) {
    final colors = M3ETheme.of(context).colorScheme;
    return ExcludeSemantics(
      child: M3EShapeContainer(
        kind: shape,
        width: extent,
        height: extent,
        color: colors.tertiaryContainer,
        child: FacilityLogoFill(
          extent: extent,
          logoUrl: logoUrl,
          initials: initials,
          foreground: colors.onTertiaryContainer,
        ),
      ),
    );
  }
}

/// What goes inside a facility's shape: the logo filling it, else the initials, else a hospital icon.
final class FacilityLogoFill extends StatelessWidget {
  const FacilityLogoFill({
    super.key,
    required this.extent,
    required this.logoUrl,
    required this.foreground,
    this.initials = '',
  });

  final double extent;
  final String? logoUrl;
  final String initials;

  /// The colour of the initials or the icon, which the surface behind them decides.
  final Color foreground;

  /// Whether there is a logo or initials to draw, for a place that draws nothing otherwise.
  static bool hasMark({String? logoUrl, String initials = ''}) =>
      (logoUrl != null && logoUrl.isNotEmpty) || initials.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final fallback = initials.isEmpty
        ? Icon(
            Symbols.local_hospital_rounded,
            size: extent * 0.45,
            color: foreground,
          )
        : Center(
            child: Text(
              initials,
              maxLines: 1,
              style: TextStyle(
                fontSize: extent * 0.36,
                fontWeight: FontWeight.w700,
                color: foreground,
              ),
            ),
          );
    final logo = logoUrl;
    if (logo == null || logo.isEmpty) return fallback;
    return Image.network(
      logo,
      width: extent,
      height: extent,
      fit: BoxFit.cover,
      webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
      errorBuilder: (_, _, _) => fallback,
      cacheWidth: (extent * MediaQuery.devicePixelRatioOf(context)).ceil(),
    );
  }
}
