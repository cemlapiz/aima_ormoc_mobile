import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/donor_models.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../theme/home_card_theme.dart';
import '../../../core/facility_logo.dart';
import '../../../core/top_alert.dart';
import '../view_models/drive_schedule_labels.dart';
import 'drive_cover.dart';
import 'drive_info_row.dart';
import 'drive_status_label.dart';
import 'view_location_button.dart';

/// Groups the drive logistics, response action, and preparation checklist.
final class DriveDetailsBody extends StatelessWidget {
  const DriveDetailsBody({
    super.key,
    required this.drive,
    required this.repository,
    required this.schedule,
    required this.willingnessButton,
    required this.showVenueHeading,
  });

  final BloodDrive drive;
  final DonorRepository repository;
  final DriveScheduleLabels schedule;
  final Widget willingnessButton;
  final bool showVenueHeading;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final spacing = theme.spacing;
    return ListView(
      padding: EdgeInsetsDirectional.all(spacing.xl),
      children: [
        if (drive.hasCover) ...[
          ClipRRect(
            borderRadius: M3EShapes.radiusExtraLarge,
            child: DriveCover(url: drive.bannerUrl!, venue: drive.venue),
          ),
          SizedBox(height: spacing.lg),
        ],
        if (showVenueHeading) ...[
          Semantics(
            header: true,
            child: Text(drive.venue, style: theme.typeScale.headlineMedium),
          ),
          SizedBox(height: spacing.lg),
        ],
        _DriveFacilityHeading(drive: drive),
        SizedBox(height: spacing.lg),
        _DriveLogistics(drive: drive, schedule: schedule),
        SizedBox(height: spacing.lg),
        willingnessButton,
        if (!drive.isWilling && !drive.canVote) ...[
          SizedBox(height: spacing.sm),
          Text(
            drive.voteBlockedReason ?? l10n.driveResponseBlocked,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
        if (!repository.isLive) ...[
          SizedBox(height: spacing.md),
          M3EButton.outlined(
            onPressed: () {
              TopAlert.show(context, l10n.driveDemoReminderAdded(drive.venue));
              Navigator.of(context).pop();
            },
            child: Text(l10n.driveAddDemoReminder),
          ),
        ],
        SizedBox(height: spacing.xl),
        const _DrivePreparationChecklist(),
      ],
    );
  }
}

final class _DriveFacilityHeading extends StatelessWidget {
  const _DriveFacilityHeading({required this.drive});

  final BloodDrive drive;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final facilityTheme = HomeCardTheme.of(context);
    return Semantics(
      header: true,
      child: Row(
        spacing: theme.spacing.md,
        children: [
          FacilityLogo(
            shape: facilityTheme.facilityShape(drive.organizer),
            extent: facilityTheme.facilityHeadingLogoExtent,
            logoUrl: drive.organizerLogoUrl,
            initials: drive.organizerInitials,
          ),
          Flexible(
            child: Text(
              drive.organizer,
              style: theme.typography.emphasized.titleMedium.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

final class _DriveLogistics extends StatelessWidget {
  const _DriveLogistics({required this.drive, required this.schedule});

  final BloodDrive drive;
  final DriveScheduleLabels schedule;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: theme.spacing.md,
      children: [
        DriveStatusLabel(isOngoing: drive.phase == 'Ongoing', compact: false),
        DriveInfoRow(
          icon: Symbols.calendar_month_rounded,
          title: schedule.date,
          emphasized: true,
        ),
        DriveInfoRow(icon: Symbols.schedule_rounded, title: schedule.time),
        DriveInfoRow(
          icon: Symbols.location_on_rounded,
          title: drive.address,
          action: ViewLocationButton(drive: drive),
        ),
      ],
    );
  }
}

final class _DrivePreparationChecklist extends StatelessWidget {
  const _DrivePreparationChecklist();

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return M3ECard(
      variant: M3ECardVariant.filled,
      color: theme.colorScheme.surface,
      padding: EdgeInsetsDirectional.all(theme.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: theme.spacing.sm,
        children: [
          Semantics(
            header: true,
            child: Text(
              l10n.drivePreparationTitle,
              style: theme.typography.emphasized.titleMedium,
            ),
          ),
          for (final item in [
            l10n.drivePreparationSleep,
            l10n.drivePreparationHydrate,
            l10n.drivePreparationMeal,
            l10n.drivePreparationAlcohol,
            l10n.drivePreparationId,
          ])
            DriveInfoRow(icon: Symbols.check_circle_rounded, title: item),
        ],
      ),
    );
  }
}
