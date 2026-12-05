import 'package:flutter/material.dart';
import 'package:material_3_expressive/material_3_expressive.dart';

import '../../../../core/platform/link_opener.dart';
import '../../../../domain/models/donor_models.dart';
import '../../../../domain/models/drive_location.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../theme/request_detail_theme.dart';
import '../../../core/top_alert.dart';

import 'package:material_symbols_icons/symbols.dart';

/// R7.4: a dismissible top banner for what the donor's situation means for this request, in the server's words (a visit
/// underway, or not eligible yet). Nothing is drawn when there is nothing to say.
class RequestGuidanceCard extends StatefulWidget {
  const RequestGuidanceCard({super.key, required this.request});

  final DonorBloodRequest request;

  @override
  State<RequestGuidanceCard> createState() => _RequestGuidanceCardState();
}

class _RequestGuidanceCardState extends State<RequestGuidanceCard> {
  bool _dismissed = false;

  @override
  Widget build(BuildContext context) {
    final message = widget.request.guidanceMessage;
    if (_dismissed ||
        widget.request.guidanceState == 'none' ||
        message == null) {
      return const SizedBox.shrink();
    }
    final theme = M3ETheme.of(context);
    final colors = theme.colorScheme;

    return Semantics(
      liveRegion: true,
      child: Padding(
        padding: EdgeInsetsDirectional.only(
          top: theme.spacing.md,
          bottom: theme.spacing.lg,
        ),
        child: M3ECard(
          variant: M3ECardVariant.filled,
          color: colors.surfaceContainerHigh,
          padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 8, 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  message,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurface,
                  ),
                ),
              ),
              M3EIconButton(
                variant: M3EIconButtonVariant.standard,
                size: M3EIconButtonSize.xs,
                tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                semanticLabel: MaterialLocalizations.of(context)
                    .closeButtonTooltip,
                icon: Icon(
                  Symbols.close_rounded,
                  color: colors.onSurfaceVariant,
                ),
                onPressed: () => setState(() => _dismissed = true),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// R3.4, R7.4: the blood banks the donor could give at, each shown with the request it answers, its distance and its
/// published hours and contacts. Uses the facility page's information layout so a donor can act on the connection
/// instead of reading a wall of text.
class DonationLocationsSection extends StatelessWidget {
  const DonationLocationsSection({
    super.key,
    required this.locations,
    this.requestReference,
  });

  final List<DonationLocation> locations;

  /// Shown under a location's name so the sheet stays tied to the request it was opened from.
  final String? requestReference;

  static Future<void> open(
    BuildContext context,
    Uri link,
    String failure,
  ) async {
    final opened = await openExternalLink(link);
    if (!opened && context.mounted) TopAlert.show(context, failure);
  }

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
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          )
        else
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: theme.spacing.md,
            children: [
              for (final bank in locations)
                _DonationLocationCard(
                  bank: bank,
                  requestReference: requestReference,
                ),
            ],
          ),
      ],
    );
  }
}

final class _DonationLocationCard extends StatelessWidget {
  const _DonationLocationCard({
    required this.bank,
    required this.requestReference,
  });

  final DonationLocation bank;
  final String? requestReference;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final phone = bank.contacts
        .where((contact) => contact.isPhone)
        .map((contact) => phoneLink(contact.value))
        .where(isOpenableLink)
        .firstOrNull;
    final maps = bank.mapsQuery.trim().isNotEmpty
        ? bank.mapsQuery
        : bank.address;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: theme.spacing.sm,
      children: [
        _LocationHeading(bank: bank, requestReference: requestReference),
        if (bank.address.isNotEmpty)
          _LocationFact(icon: Symbols.place_rounded, text: bank.address),
        if (bank.distanceKm != null)
          _LocationFact(
            icon: Symbols.straighten_rounded,
            text: l10n.locationDistance(bank.distanceKm!.toStringAsFixed(2)),
          ),
        if (bank.donationHours.isNotEmpty)
          _LocationSchedule(today: bank.hoursToday, hours: bank.donationHours),
        for (final contact in bank.contacts)
          _LocationFact(
            icon: contact.isPhone
                ? Symbols.phone_rounded
                : Symbols.mail_rounded,
            text: contact.value,
          ),
        Row(
          children: [
            if (phone != null)
              M3EButton(
                onPressed: () => DonationLocationsSection.open(
                  context,
                  phone,
                  l10n.facilityCallFailed,
                ),
                icon: const Icon(Symbols.call_rounded),
                label: Text(l10n.facilityCall),
                style: M3EButtonStyle.text,
              ),
            if (maps.trim().isNotEmpty)
              M3EButton(
                onPressed: () => DonationLocationsSection.open(
                  context,
                  locationLink(maps),
                  l10n.driveOpenLocationFailed,
                ),
                icon: const Icon(Symbols.directions_rounded),
                label: Text(l10n.facilityDirections),
                style: M3EButtonStyle.text,
              ),
          ],
        ),
      ],
    );
  }
}

/// The request-to-facility link, read before the address or hours.
final class _LocationHeading extends StatelessWidget {
  const _LocationHeading({required this.bank, required this.requestReference});

  final DonationLocation bank;
  final String? requestReference;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final colors = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final connection = bank.isRequestingFacility
        ? l10n.locationRaisedRequest
        : requestReference == null
        ? null
        : '${l10n.requestDetailsReference} · $requestReference';

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: theme.spacing.sm,
      children: [
        ExcludeSemantics(
          child: Icon(Symbols.bloodtype_rounded, color: colors.primary),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                header: true,
                child: Text(
                  bank.name,
                  style: theme.typography.emphasized.titleMedium,
                ),
              ),
              if (connection != null)
                Text(
                  connection,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: bank.isRequestingFacility
                        ? colors.primary
                        : colors.onSurfaceVariant,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

final class _LocationFact extends StatelessWidget {
  const _LocationFact({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final foreground = theme.colorScheme.onSurfaceVariant;
    return Semantics(
      label: text,
      child: ExcludeSemantics(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: theme.spacing.sm,
          children: [
            Icon(
              icon,
              size: RequestDetailTheme.of(context).iconSmall,
              color: foreground,
            ),
            Expanded(
              child: Text(
                text,
                style: theme.textTheme.bodyMedium?.copyWith(color: foreground),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Same collapsible schedule pattern as the facility page, with today's hours as the summary.
final class _LocationSchedule extends StatelessWidget {
  const _LocationSchedule({required this.today, required this.hours});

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

    return M3EList(
      color: colors.surfaceContainerLow,
      expandStyle: M3EExpandableStyle(
        color: colors.surfaceContainerLow,
        expandedStateFill: false,
      ),
      itemCount: 1,
      itemBuilder: (context, _) => M3EListItem(
        headline: l10n.facilityScheduleSection,
        supportingText: today.isNotEmpty ? today : null,
        expanded: M3EExpandableExpanded.content(
          Column(
            children: [
              for (var i = 0; i < rows.length; i++) ...[
                if (i > 0) const Divider(height: 1),
                Padding(
                  padding: EdgeInsetsDirectional.symmetric(
                    vertical: theme.spacing.sm,
                  ),
                  child: Row(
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
                          style: theme.typography.emphasized.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
