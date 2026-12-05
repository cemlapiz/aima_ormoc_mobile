import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/donor_models.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../theme/home_card_theme.dart';
import '../../../core/facility_logo.dart';
import '../view_models/drive_schedule_labels.dart';
import 'drive_cover.dart';
import 'drive_info_row.dart';
import 'drive_status_label.dart';
import 'drive_willingness_button.dart';

import 'package:material_symbols_icons/symbols.dart';

/// Opens a drive's details and offers a separate willingness action.
class BloodDrivePreviewCard extends StatelessWidget {
  BloodDrivePreviewCard({
    super.key,
    required this.drive,
    required this.repository,
    required this.onPressed,
    this.facilityId,
  }) : _schedule = DriveScheduleLabels.fromDrive(drive);

  final BloodDrive drive;
  final DonorRepository repository;
  final VoidCallback onPressed;

  /// The hosting facility's API slug, when the directory can resolve its name.
  final String? facilityId;
  final DriveScheduleLabels _schedule;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;
    final isOngoing = drive.phase == 'Ongoing';
    // Ongoing drives invert the secondary pair, as the home header does.
    final onCard = isOngoing ? theme.colorScheme.secondaryContainer : null;
    return M3ECard(
      variant: M3ECardVariant.filled,
      color: isOngoing
          ? theme.colorScheme.onSecondaryContainer
          : theme.colorScheme.surface,
      borderRadius: M3EShapes.radiusExtraLarge,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // The cover opens the details like the rest of the card; the card's own button is the one a screen reader reads.
          if (drive.hasCover)
            Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: onPressed,
                child: DriveCover(url: drive.bannerUrl!, venue: drive.venue),
              ),
            ),
          Semantics(
            button: true,
            label: l10n.driveOpenDetails,
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: onPressed,
                child: Padding(
                  padding: EdgeInsetsDirectional.all(spacing.xl),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _DriveCardHeader(
                        isOngoing: isOngoing,
                        foreground: onCard,
                        drive: drive,
                        facilityShape: HomeCardTheme.of(context)
                            .facilityShape(facilityId ?? drive.organizer),
                        // The status label already reads "Ongoing".
                        countdown: isOngoing
                            ? ''
                            : _schedule.daysUntil > 0
                            ? l10n.driveDaysToGo(_schedule.daysUntil)
                            : _schedule.daysUntil == 0
                            ? l10n.driveToday
                            : '',
                      ),
                      SizedBox(height: spacing.lg),
                      DriveInfoRow(
                        icon: Symbols.calendar_month_rounded,
                        title: _schedule.date,
                        emphasized: true,
                        foregroundColor: onCard,
                      ),
                      SizedBox(height: spacing.md),
                      DriveInfoRow(
                        icon: Symbols.schedule_rounded,
                        title: _schedule.time,
                        foregroundColor: onCard,
                      ),
                      SizedBox(height: spacing.md),
                      DriveInfoRow(
                        icon: Symbols.location_on_rounded,
                        title: drive.address,
                        foregroundColor: onCard,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(
              spacing.xl,
              0,
              spacing.xl,
              spacing.xl,
            ),
            child: DriveWillingnessButton(
              key: ValueKey(drive.id),
              drive: drive,
              repository: repository,
              // A primary button would vanish into the inverted card. Only the
              // enabled colors are overridden, so disabled stays muted.
              decoration: isOngoing
                  ? M3EButtonDecoration.styleFrom(
                      backgroundColor: theme.colorScheme.onSecondary,
                      foregroundColor: theme.colorScheme.onSecondaryContainer,
                    )
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}

class _DriveCardHeader extends StatelessWidget {
  const _DriveCardHeader({
    required this.isOngoing,
    required this.drive,
    required this.facilityShape,
    required this.countdown,
    this.foreground,
  });

  final bool isOngoing;
  final BloodDrive drive;
  final String countdown;
  final M3EShapeKind facilityShape;

  /// Overrides the card's own text color on a tinted surface.
  final Color? foreground;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: theme.spacing.md,
          runSpacing: theme.spacing.sm,
          children: [
            DriveStatusLabel(isOngoing: isOngoing, foregroundColor: foreground),
            if (countdown.isNotEmpty)
              Text(
                countdown,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: isOngoing
                      ? theme.colorScheme.primary
                      : theme.colorScheme.onSurfaceVariant,
                ),
              ),
          ],
        ),
        SizedBox(height: theme.spacing.lg),
        _DriveFacilityIdentity(
          facilityShape: facilityShape,
          title: drive.venue,
          facility: drive.organizer,
          logoUrl: drive.organizerLogoUrl,
          initials: drive.organizerInitials,
          foreground: foreground,
        ),
      ],
    );
  }
}

class _DriveFacilityIdentity extends StatelessWidget {
  const _DriveFacilityIdentity({
    required this.facilityShape,
    required this.title,
    required this.facility,
    required this.logoUrl,
    required this.initials,
    this.foreground,
  });

  final String title;
  final String facility;
  final String? logoUrl;
  final String initials;
  final M3EShapeKind facilityShape;
  final Color? foreground;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final tokens = HomeCardTheme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FacilityLogo(
          shape: facilityShape,
          extent: tokens.facilityLogoExtent,
          logoUrl: logoUrl,
          initials: initials,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.typography.emphasized.bodyLarge.copyWith(
                  color: foreground,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                facility,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: foreground ?? theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
