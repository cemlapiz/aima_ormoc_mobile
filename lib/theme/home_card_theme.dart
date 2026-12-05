import 'package:material_ui/material_ui.dart';
import 'package:material_3_expressive/material_3_expressive.dart';

import 'card_primitives.dart';

/// Paired surfaces and geometry for facilities and the active donation visit.
@immutable
class HomeCardTheme extends ThemeExtension<HomeCardTheme> {
  const HomeCardTheme({
    required this.facilitySurface,
    required this.onFacilitySurface,
    required this.facilitySupporting,
    required this.facilityIllustration,
    required this.onFacilityIllustration,
  });

  static const light = HomeCardTheme(
    facilitySurface: CardPrimitives.rgbFFF7F5,
    onFacilitySurface: CardPrimitives.rgb302324,
    facilitySupporting: CardPrimitives.rgb6E5558,
    facilityIllustration: CardPrimitives.rgbF5DFE0,
    onFacilityIllustration: CardPrimitives.rgb713C41,
  );

  static const dark = HomeCardTheme(
    facilitySurface: CardPrimitives.rgb302124,
    onFacilitySurface: CardPrimitives.rgbFFF0EB,
    facilitySupporting: CardPrimitives.rgbDFC1C4,
    facilityIllustration: CardPrimitives.rgb553138,
    onFacilityIllustration: CardPrimitives.rgbFFD8C9,
  );

  final Color facilitySurface;
  final Color onFacilitySurface;
  final Color facilitySupporting;
  final Color facilityIllustration;
  final Color onFacilityIllustration;

  EdgeInsetsGeometry get cardPadding => const EdgeInsetsDirectional.all(20);
  EdgeInsetsGeometry get facilityCardPadding =>
      const EdgeInsetsDirectional.fromSTEB(20, 16, 20, 24);
  EdgeInsetsGeometry get statCardPadding =>
      const EdgeInsetsDirectional.fromSTEB(16, 16, 12, 12);
  double get statCardsGap => 12;
  double get statLabelValueGap => 4;
  double get statCardMinWidth => 144;
  EdgeInsetsGeometry get actionPadding =>
      const EdgeInsetsDirectional.symmetric(horizontal: 16, vertical: 12);
  BorderRadius get cardRadius => BorderRadius.circular(24);
  double get spaceSmall => 8;
  double get spaceMedium => 12;
  double get spaceLarge => 20;
  double get graphicExtent => 208;
  double get facilityHeaderPhotoGap => 16;
  double get facilityPhotoIdentityGap => 24;
  double get facilityIdentityGap => 4;
  double get graphicIconSize => 64;
  double get facilityLogoExtent => 60;
  double get facilityHeadingLogoExtent => 48;
  double get visitGraphicExtent => 248;
  double get visitIconExtent => 44;
  double get actionExtent => 48;
  double get facilityCardMaxWidth => 344;
  double get facilityCardViewportFraction => .88;
  double get facilityDirectoryMaxWidth => 760;
  double get facilityBrowseExtent => graphicExtent + actionExtent;

  /// Keeps the browse label readable and its target generous at large text sizes.
  M3EButtonSize facilityBrowseButtonSize(TextScaler scaler) => M3EButtonSize.sm
      .copyWith(height: scaler.scale(actionExtent), hPadding: spaceMedium);

  /// Keeps a facility's broad silhouette stable using its API slug.
  ///
  /// Registered names are aliases for feeds that only publish a facility name.
  /// Keep the fallback pool and checksum fixed: changing either remaps facilities.
  M3EShapeKind facilityShape(String facilityId) {
    switch (facilityId.trim().toLowerCase()) {
      case 'gatchalian-medical-center':
      case 'gatchalian medical center':
        return M3EShapeKind.cookie9Sided;
      case 'ospa-fmc':
      case 'ospa - fmc':
        return M3EShapeKind.clover4Leaf;
      case 'prc-ormoc-city':
      case 'prc ormoc city':
        return M3EShapeKind.square;
    }
    // ponytail: three silhouettes can repeat; add explicit overrides if needed.
    const shapes = [
      M3EShapeKind.cookie9Sided,
      M3EShapeKind.clover4Leaf,
      M3EShapeKind.square,
    ];
    final checksum = facilityId.codeUnits.fold(
      0,
      (value, unit) => (value * 31 + unit) % 0x7fffffff,
    );
    return shapes[checksum % shapes.length];
  }

  Duration get skeletonDelay => const Duration(milliseconds: 200);

  /// Fails early when a composition root forgot to install the card theme.
  static HomeCardTheme of(BuildContext context) {
    final theme = Theme.of(context).extension<HomeCardTheme>();
    assert(theme != null, 'Install HomeCardTheme with buildMaterialTheme().');
    return theme!;
  }

  @override
  HomeCardTheme copyWith({
    Color? facilitySurface,
    Color? onFacilitySurface,
    Color? facilitySupporting,
    Color? facilityIllustration,
    Color? onFacilityIllustration,
  }) => HomeCardTheme(
    facilitySurface: facilitySurface ?? this.facilitySurface,
    onFacilitySurface: onFacilitySurface ?? this.onFacilitySurface,
    facilitySupporting: facilitySupporting ?? this.facilitySupporting,
    facilityIllustration: facilityIllustration ?? this.facilityIllustration,
    onFacilityIllustration:
        onFacilityIllustration ?? this.onFacilityIllustration,
  );

  @override
  HomeCardTheme lerp(HomeCardTheme? other, double t) {
    if (other == null) return this;
    return HomeCardTheme(
      facilitySurface: Color.lerp(facilitySurface, other.facilitySurface, t)!,
      onFacilitySurface: Color.lerp(
        onFacilitySurface,
        other.onFacilitySurface,
        t,
      )!,
      facilitySupporting: Color.lerp(
        facilitySupporting,
        other.facilitySupporting,
        t,
      )!,
      facilityIllustration: Color.lerp(
        facilityIllustration,
        other.facilityIllustration,
        t,
      )!,
      onFacilityIllustration: Color.lerp(
        onFacilityIllustration,
        other.onFacilityIllustration,
        t,
      )!,
    );
  }
}
