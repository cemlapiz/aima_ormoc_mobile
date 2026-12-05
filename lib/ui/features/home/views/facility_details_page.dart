import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/platform/link_opener.dart';
import '../../../../domain/models/donor_models.dart';
import '../../../../domain/models/drive_location.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../theme/home_card_theme.dart';
import '../../../core/facility_logo.dart';
import '../../../core/top_alert.dart';
import 'facility_blood_supply.dart';

/// Shows a facility's profile, public contacts, hours, and blood supply.
final class FacilityDetailsPage extends StatelessWidget {
  /// Displays the facility selected in the directory.
  const FacilityDetailsPage({
    super.key,
    required this.facility,
    this.distanceKm,
  });

  /// The directory entry whose public details the page displays.
  final BloodFacility facility;

  /// Straight-line distance from the donor, when the page was opened from a request.
  final double? distanceKm;

  /// Pushes the facility page above the current screen.
  static void show(
    BuildContext context, {
    required BloodFacility facility,
    double? distanceKm,
  }) {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) =>
            FacilityDetailsPage(facility: facility, distanceKm: distanceKm),
      ),
    );
  }

  Future<void> _open(BuildContext context, Uri link, String failure) async {
    final opened = await openExternalLink(link);
    if (!opened && context.mounted) TopAlert.show(context, failure);
  }

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final tokens = HomeCardTheme.of(context);
    final surface = theme.colorScheme.surfaceContainerLowest;
    final phone = facility.contacts
        .where((contact) => contact.isPhone)
        .map((contact) => phoneLink(contact.value))
        .where(isOpenableLink)
        .firstOrNull;
    final mapsQuery = facility.mapsQuery.trim().isNotEmpty
        ? facility.mapsQuery
        : facility.address;

    return Scaffold(
      backgroundColor: surface,
      appBar: M3EAppBar.top(
        backgroundColor: surface,
        leading: const BackButton(),
        title: Text(
          facility.name,
          style: theme.typography.emphasized.titleMedium,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          if (phone != null)
            IconButton(
              tooltip: l10n.facilityCall,
              onPressed: () => _open(context, phone, l10n.facilityCallFailed),
              icon: const ExcludeSemantics(child: Icon(Symbols.call_rounded)),
            ),
          if (mapsQuery.trim().isNotEmpty)
            IconButton(
              tooltip: l10n.facilityDirections,
              onPressed: () => _open(
                context,
                locationLink(mapsQuery),
                l10n.driveOpenLocationFailed,
              ),
              icon: const ExcludeSemantics(
                child: Icon(Symbols.directions_rounded),
              ),
            ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: tokens.facilityDirectoryMaxWidth,
            ),
            child: ListView(
              padding: EdgeInsetsDirectional.fromSTEB(
                tokens.spaceLarge,
                0,
                tokens.spaceLarge,
                tokens.spaceLarge,
              ),
              children: [
                _FacilityProfile(facility: facility),
                SizedBox(height: theme.spacing.xl),
                FacilityBloodSupply(groups: facility.scarcityGroups),
                SizedBox(height: theme.spacing.xl),
                _FacilityInformation(
                  facility: facility,
                  distanceKm: distanceKm,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

final class _FacilityProfile extends StatelessWidget {
  const _FacilityProfile({required this.facility});

  final BloodFacility facility;

  @override
  Widget build(BuildContext context) {
    final imageId = switch (facility.id) {
      'BSF-PRC-ORM' => 'prc-ormoc-city',
      'BSF-OSPA-CAN' => 'ospa-fmc',
      'BSF-ODH-COG' => 'ormoc-district-hospital',
      final id => id,
    };

    return _FacilityProfileImages(
      imageId: imageId,
      logoUrl: facility.logoUrl,
      initials: facility.initials,
      name: facility.name,
      classification: facility.kindLabel,
    );
  }
}

final class _FacilityProfileImages extends StatelessWidget {
  const _FacilityProfileImages({
    required this.imageId,
    required this.logoUrl,
    required this.initials,
    required this.name,
    required this.classification,
  });

  final String imageId;
  final String? logoUrl;
  final String initials;
  final String name;
  final String classification;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final tokens = HomeCardTheme.of(context);
    final logoExtent = tokens.facilityLogoExtent;

    return Stack(
      children: [
        ExcludeSemantics(
          child: ClipRRect(
            borderRadius: tokens.cardRadius,
            child: AspectRatio(
              aspectRatio: 2.4,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: ColoredBox(
                      color: tokens.facilityIllustration,
                      child: Image.asset(
                        'assets/facilities/$imageId.png',
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Icon(
                          Symbols.location_city_rounded,
                          size: tokens.graphicIconSize,
                          color: tokens.onFacilityIllustration,
                        ),
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            theme.colorScheme.scrim.withValues(alpha: .88),
                            theme.colorScheme.scrim.withValues(alpha: .35),
                            Colors.transparent,
                          ],
                          stops: const [0, .45, 1],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        PositionedDirectional(
          start: tokens.spaceMedium,
          bottom: tokens.spaceMedium,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            spacing: tokens.spaceMedium,
            children: [
              ExcludeSemantics(
                child: M3EShapeContainer(
                  kind: tokens.facilityShape(imageId),
                  width: logoExtent,
                  height: logoExtent,
                  color: theme.colorScheme.surfaceContainerLowest,
                  child: M3EShapeContainer(
                    kind: tokens.facilityShape(imageId),
                    width: logoExtent - 6,
                    height: logoExtent - 6,
                    color: tokens.facilityIllustration,
                    child: FacilityLogoFill(
                      extent: logoExtent,
                      logoUrl: logoUrl,
                      initials: initials,
                      foreground: tokens.onFacilityIllustration,
                    ),
                  ),
                ),
              ),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(
                        name,
                        style: theme.typography.emphasized.titleMedium.copyWith(
                          color: theme.colorScheme.onInverseSurface,
                        ),
                      ),
                    ),
                    SizedBox(height: tokens.facilityIdentityGap),
                    Text(
                      classification,
                      style: theme.typography.baseline.bodyMedium.copyWith(
                        color: theme.colorScheme.onInverseSurface.withValues(
                          alpha: .85,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

final class _FacilityInformation extends StatelessWidget {
  const _FacilityInformation({
    required this.facility,
    required this.distanceKm,
  });

  final BloodFacility facility;
  final double? distanceKm;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final hours = facility.acceptsDonations && facility.donationHours.isNotEmpty
        ? facility.donationHours
        : facility.workHours;
    final shownDistance = distanceKm ?? facility.distanceKm;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: theme.spacing.xl,
      children: [
        _FacilitySection(
          title: l10n.facilityDetailsSection,
          children: [
            _FacilityInfoRow(
              icon: Symbols.bloodtype_rounded,
              child: Text(
                facility.acceptsDonations
                    ? l10n.facilityAcceptsDonors
                    : l10n.facilityNoCollection,
              ),
            ),
            if (shownDistance != null)
              _FacilityInfoRow(
                icon: Symbols.straighten_rounded,
                child: Text(
                  l10n.locationDistance(shownDistance.toStringAsFixed(2)),
                ),
              ),
            if (facility.address.isNotEmpty)
              _FacilityInfoRow(
                icon: Symbols.place_rounded,
                child: Text(facility.address),
              ),
          ],
        ),
        if (facility.operatingHours.isNotEmpty || hours.isNotEmpty)
          _FacilitySchedule(today: facility.operatingHours, hours: hours),
        if (facility.contacts.isNotEmpty)
          _FacilitySection(
            title: l10n.facilityContactsSection,
            children: [
              for (final contact in facility.contacts)
                _FacilityInfoRow(
                  icon: contact.isPhone
                      ? Symbols.phone_rounded
                      : Symbols.mail_rounded,
                  child: Text(contact.value),
                ),
            ],
          ),
      ],
    );
  }
}

final class _FacilitySection extends StatelessWidget {
  const _FacilitySection({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: theme.spacing.sm,
      children: [
        Semantics(
          header: true,
          child: Text(title, style: theme.textTheme.titleMedium),
        ),
        ...children,
      ],
    );
  }
}

final class _FacilitySchedule extends StatelessWidget {
  const _FacilitySchedule({required this.today, required this.hours});

  final String today;
  final List<FacilityHours> hours;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final rows = _ScheduleRows(today: today, hours: hours);
    if (hours.isEmpty) return rows;

    final sameTime = hours.every((row) => row.text == hours.first.text);
    final time = hours.first.text;
    final String? summary = !sameTime
        ? null
        : time == '24 hours'
        ? l10n.facilityScheduleAlwaysOpen
        : l10n.facilityScheduleDaily(time);
    return M3EList(
      color: theme.colorScheme.surface,
      expandStyle: M3EExpandableStyle(
        color: theme.colorScheme.surface,
        expandedStateFill: false,
      ),
      itemCount: 1,
      itemBuilder: (context, _) => M3EListItem(
        headline: l10n.facilityScheduleSection,
        supportingText: summary,
        expanded: M3EExpandableExpanded.content(rows),
      ),
    );
  }
}

final class _ScheduleRows extends StatelessWidget {
  const _ScheduleRows({required this.today, required this.hours});

  final String today;
  final List<FacilityHours> hours;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final colors = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final rows = [
      if (today.isNotEmpty) (l10n.facilityToday, today),
      for (final row in hours) (row.day, row.text),
    ];
    return Column(
      children: [
        for (var i = 0; i < rows.length; i++) ...[
          if (i > 0) const Divider(height: 1),
          Padding(
            padding: EdgeInsetsDirectional.symmetric(
              vertical: theme.spacing.sm,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: theme.spacing.sm,
              children: [
                Expanded(
                  child: Text(
                    rows[i].$1,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    rows[i].$2,
                    textAlign: TextAlign.end,
                    style: theme.typography.emphasized.bodyMedium.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

final class _FacilityInfoRow extends StatelessWidget {
  const _FacilityInfoRow({required this.icon, required this.child});

  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: theme.spacing.sm,
      children: [
        ExcludeSemantics(
          child: Icon(
            icon,
            size: 20,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        Expanded(child: child),
      ],
    );
  }
}
