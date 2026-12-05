import 'dart:math' as math;

import 'package:flutter/semantics.dart';

import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../domain/models/donor_models.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../theme/home_card_theme.dart';
import '../../../core/facility_logo.dart';

import 'package:material_symbols_icons/symbols.dart';

/// A facility's identity and published hours, without invented availability.
class FacilityPreviewCard extends StatelessWidget {
  const FacilityPreviewCard({
    super.key,
    required this.facility,
    required this.onOpen,
  });

  final BloodFacility facility;
  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context) {
    final tokens = HomeCardTheme.of(context);
    return Semantics(
      container: true,
      child: M3ECard(
        variant: M3ECardVariant.filled,
        color: tokens.facilitySurface,
        borderRadius: tokens.cardRadius,
        padding: tokens.facilityCardPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _FacilityHeading(facility: facility, onOpen: onOpen),
            SizedBox(height: tokens.facilityHeaderPhotoGap),
            _FacilityPhoto(facility: facility),
            SizedBox(height: tokens.facilityPhotoIdentityGap),
            _FacilityIdentity(facility: facility),
          ],
        ),
      ),
    );
  }
}

class _FacilityHeading extends StatelessWidget {
  const _FacilityHeading({required this.facility, required this.onOpen});

  final BloodFacility facility;
  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context) {
    final tokens = HomeCardTheme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return Row(
      children: [
        Expanded(
          child: Text(
            facility.kindLabel,
            style: M3ETheme.of(context).textTheme.bodyMedium
                ?.copyWith(color: tokens.facilitySupporting),
          ),
        ),
        Semantics(
          button: true,
          sortKey: const OrdinalSortKey(1),
          child: M3EIconButton(
            variant: M3EIconButtonVariant.outlined,
            size: M3EIconButtonSize.xs,
            shape: M3EIconButtonShapeVariant.round,
            tooltip: l10n.facilityOpenDetails(facility.name),
            semanticLabel: l10n.facilityOpenDetails(facility.name),
            onPressed: () => onOpen(facility.id),
            icon: ExcludeSemantics(
              child: Icon(
                Symbols.arrow_outward_rounded,
                color: tokens.facilitySupporting,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _FacilityIdentity extends StatelessWidget {
  const _FacilityIdentity({required this.facility});

  final BloodFacility facility;

  @override
  Widget build(BuildContext context) {
    final tokens = HomeCardTheme.of(context);
    final theme = M3ETheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          sortKey: const OrdinalSortKey(0),
          child: Text(
            facility.name,
            textAlign: TextAlign.center,
            style: theme.typography.emphasized.titleLarge.copyWith(
              color: tokens.onFacilitySurface,
            ),
          ),
        ),
        SizedBox(height: tokens.facilityIdentityGap),
        if (facility.address.isNotEmpty)
          Semantics(
            label: facility.address,
            sortKey: const OrdinalSortKey(2),
            child: ExcludeSemantics(
              child: Text(
                facility.address,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: tokens.facilitySupporting,
                ),
              ),
            ),
          ),
        SizedBox(height: tokens.spaceMedium),
        Semantics(
          sortKey: const OrdinalSortKey(3),
          child: Text(
            facility.operatingHours,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: tokens.onFacilityIllustration,
            ),
          ),
        ),
      ],
    );
  }
}

class _FacilityPhoto extends StatelessWidget {
  const _FacilityPhoto({required this.facility});

  final BloodFacility facility;

  @override
  Widget build(BuildContext context) {
    final tokens = HomeCardTheme.of(context);
    return ExcludeSemantics(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final extent = math.min(constraints.maxWidth, tokens.graphicExtent);
          return Center(
            child: M3EShapeContainer(
              kind: tokens.facilityShape(facility.id),
              width: extent,
              height: extent,
              color: tokens.facilityIllustration,
              child: Image.asset(
                'assets/facilities/${facility.id}.png',
                width: extent,
                height: extent,
                fit: BoxFit.cover,
                cacheWidth: (extent * MediaQuery.devicePixelRatioOf(context))
                    .ceil(),
                // A facility with no bundled photo shows its own mark (B99): its logo, or its initials.
                errorBuilder: (_, _, _) =>
                    _FacilityPhotoFallback(facility: facility, extent: extent),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _FacilityPhotoFallback extends StatelessWidget {
  const _FacilityPhotoFallback({required this.facility, required this.extent});

  final BloodFacility facility;
  final double extent;

  @override
  Widget build(BuildContext context) {
    final tokens = HomeCardTheme.of(context);
    if (FacilityLogoFill.hasMark(
      logoUrl: facility.logoUrl,
      initials: facility.initials,
    )) {
      return FacilityLogoFill(
        extent: extent,
        logoUrl: facility.logoUrl,
        initials: facility.initials,
        foreground: tokens.onFacilityIllustration,
      );
    }
    return Center(
      child: Icon(
        Symbols.location_city_rounded,
        color: tokens.onFacilityIllustration,
        size: tokens.graphicIconSize,
      ),
    );
  }
}
