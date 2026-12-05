import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../domain/models/donor_models.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../theme/request_detail_theme.dart';

/// Shows the requesting facility and the donation options its API flag allows.
final class RequestFacilitySection extends StatelessWidget {
  const RequestFacilitySection({
    super.key,
    required this.facilityName,
    required this.address,
    required this.acceptsDonations,
    required this.locations,
    required this.onOpenLocation,
    this.onOpenFacility,
  });

  final String facilityName;
  final String address;
  final bool acceptsDonations;
  final List<DonationLocation> locations;
  final ValueChanged<DonationLocation> onOpenLocation;
  final VoidCallback? onOpenFacility;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _RequestingFacilityHeader(
          facilityName: facilityName,
          address: address,
          acceptsDonations: acceptsDonations,
          onOpen: onOpenFacility,
        ),
        if (!acceptsDonations) ...[
          SizedBox(height: theme.spacing.xl),
          _SuggestedDonationFacilities(
            locations: locations,
            onOpen: onOpenLocation,
          ),
        ],
      ],
    );
  }
}

final class _RequestingFacilityHeader extends StatelessWidget {
  const _RequestingFacilityHeader({
    required this.facilityName,
    required this.address,
    required this.acceptsDonations,
    this.onOpen,
  });

  final String facilityName;
  final String address;
  final bool acceptsDonations;
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Semantics(
                header: true,
                child: Text(
                  facilityName,
                  style: RequestDetailTheme.of(context).emphasizedTitle(theme),
                ),
              ),
            ),
            if (onOpen != null)
              M3EIconButton(
                variant: M3EIconButtonVariant.standard,
                tooltip: l10n.facilityOpenDetails(facilityName),
                semanticLabel: l10n.facilityOpenDetails(facilityName),
                onPressed: onOpen,
                icon: Directionality.of(context) == TextDirection.rtl
                    ? const Icon(Symbols.arrow_back_rounded)
                    : const Icon(Symbols.arrow_forward_rounded),
              ),
          ],
        ),
        if (address.isNotEmpty) ...[
          SizedBox(height: theme.spacing.sm),
          _FacilityFact(icon: Symbols.location_on_rounded, label: address),
        ],
        SizedBox(height: theme.spacing.sm),
        _FacilityFact(
          icon: Symbols.local_hospital_rounded,
          label: acceptsDonations
              ? l10n.requestDetailsBloodBank
              : l10n.requestDetailsBloodStation,
        ),
        if (acceptsDonations) ...[
          SizedBox(height: theme.spacing.sm),
          _FacilityFact(
            icon: Symbols.check_circle_rounded,
            label: l10n.requestDetailsAcceptsDonors,
          ),
        ],
      ],
    );
  }
}

final class _FacilityFact extends StatelessWidget {
  const _FacilityFact({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final foreground = theme.colorScheme.onSurfaceVariant;
    return Semantics(
      label: label,
      child: ExcludeSemantics(
        child: Row(
          children: [
            Icon(
              icon,
              size: RequestDetailTheme.of(context).iconSmall,
              fill: 1,
              color: foreground,
            ),
            SizedBox(width: theme.spacing.sm),
            Expanded(
              child: Text(
                label,
                style: theme.textTheme.bodyMedium?.copyWith(color: foreground),
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.fade,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

final class _SuggestedDonationFacilities extends StatelessWidget {
  const _SuggestedDonationFacilities({
    required this.locations,
    required this.onOpen,
  });

  final List<DonationLocation> locations;
  final ValueChanged<DonationLocation> onOpen;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Text(
            l10n.requestDetailsSuggestedFacilities,
            style: theme.typography.emphasized.titleMedium,
          ),
        ),
        SizedBox(height: theme.spacing.sm),
        if (locations.isEmpty)
          Text(
            l10n.requestDetailsNoDonationLocations,
            style: theme.textTheme.bodyMedium,
          )
        else
          M3EList(
            itemCount: locations.length,
            variant: M3ECardVariant.filled,
            color: theme.colorScheme.surface,
            gap: 0,
            innerRadius: 0,
            onTap: (index) => onOpen(locations[index]),
            semanticLabelBuilder: (index) =>
                l10n.facilityOpenDetails(locations[index].name),
            itemBuilder: (context, index) => _DonationLocationItem(
              name: locations[index].name,
              address: locations[index].address,
            ),
          ),
      ],
    );
  }
}

final class _DonationLocationItem extends StatelessWidget {
  const _DonationLocationItem({required this.name, required this.address});

  final String name;
  final String address;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final scheme = theme.colorScheme;
    final item = theme.listTheme.item;
    final supporting = item.supportingStyle(theme.typeScale, scheme);
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: item.horizontalPadding,
        vertical: item.verticalPaddingFor(tall: false, largeLeading: false),
      ),
      child: Row(
        children: [
          ExcludeSemantics(
            child: Icon(
              Symbols.pin_drop_rounded,
              fill: 1,
              color: scheme.primary,
            ),
          ),
          SizedBox(width: item.resolvedGap()),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  name,
                  style: item.headlineStyle(theme.typeScale, scheme),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (address.isNotEmpty) ...[
                  SizedBox(height: theme.spacing.xs),
                  Text(
                    address,
                    style: supporting,
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.fade,
                  ),
                ],
              ],
            ),
          ),
          SizedBox(width: item.resolvedGap()),
          const ExcludeSemantics(child: Icon(Symbols.chevron_right_rounded)),
        ],
      ),
    );
  }
}
