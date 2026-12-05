import 'dart:math' as math;

import 'package:flutter/semantics.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../domain/models/donor_models.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../theme/home_card_theme.dart';
import 'facility_preview_card.dart';
import 'home_card_skeleton.dart';

/// Up to three previews and a directory action, with content-driven heights.
class FacilityCarousel extends StatelessWidget {
  const FacilityCarousel({
    super.key,
    required this.facilities,
    required this.onOpen,
    required this.onViewAll,
  });

  final List<BloodFacility> facilities;
  final ValueChanged<String> onOpen;
  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final tokens = HomeCardTheme.of(context);
      final width = math.min(
        constraints.maxWidth * tokens.facilityCardViewportFraction,
        tokens.facilityCardMaxWidth,
      );
      // Bounded to four children; a Row lets large text determine the height.
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        primary: false,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: tokens.spaceLarge,
          children: [
            for (var index = 0; index < math.min(facilities.length, 3); index++)
              SizedBox(
                key: ValueKey(facilities[index].id),
                width: width,
                child: FacilityPreviewCard(
                  facility: facilities[index],
                  onOpen: onOpen,
                ),
              ),
            if (facilities.length > 3)
              SizedBox(
                width: width,
                child: _ViewAllFacilitiesCard(onPressed: onViewAll),
              ),
          ],
        ),
      );
    },
  );
}

/// Mirrors the horizontal preview geometry while its first read is pending.
class FacilityCarouselSkeleton extends StatelessWidget {
  const FacilityCarouselSkeleton({super.key});

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final tokens = HomeCardTheme.of(context);
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        primary: false,
        child: Row(
          spacing: tokens.spaceLarge,
          children: [
            for (var index = 0; index < 2; index++)
              SizedBox(
                width: math.min(
                  constraints.maxWidth * tokens.facilityCardViewportFraction,
                  tokens.facilityCardMaxWidth,
                ),
                child: HomeCardSkeleton.facility(
                  label: AppLocalizations.of(context)!.homeFacilitiesLoading,
                ),
              ),
          ],
        ),
      );
    },
  );
}

class _ViewAllFacilitiesCard extends StatelessWidget {
  const _ViewAllFacilitiesCard({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final tokens = HomeCardTheme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return M3ECard(
      variant: M3ECardVariant.filled,
      color: tokens.facilitySurface,
      borderRadius: tokens.cardRadius,
      padding: tokens.cardPadding,
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: tokens.facilityBrowseExtent),
        child: Center(
          child: Semantics(
            button: true,
            sortKey: const OrdinalSortKey(0),
            child: M3EButton.tonal(
              onPressed: onPressed,
              size: tokens.facilityBrowseButtonSize(
                MediaQuery.textScalerOf(context),
              ),
              child: Text(
                l10n.homeFacilitiesViewAll,
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
