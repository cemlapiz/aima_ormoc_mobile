import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/ormoc_time.dart';
import '../../../../domain/models/donor_models.dart';
import '../../../core/app_theme.dart';
import 'donation_visit_sheet.dart';

/// One finished visit in the donor's history (R4.3): the date, blood group, facility and how it ended.
/// Tapping it opens the visit's timeline. Used by the profile's preview and by the full History view.
class DonationHistoryTile extends StatelessWidget {
  const DonationHistoryTile({
    super.key,
    required this.record,
    this.isDarkMode = false,
  });

  final DonationHistoryRecord record;
  final bool isDarkMode;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final isDark = isDarkMode;
    final dateFormat = DateFormat('MMM d, yyyy');
    final statusLabel = record.statusLabel;

    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 4),
      child: M3ECard(
        onPressed: () => DonationVisitSheet.show(context, record: record),
        variant: M3ECardVariant.filled,
        elevation: 0,
        padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 12, 12),
        color: theme.colorScheme.surface,
        semanticLabel: [
          dateFormat.formatOrmoc(record.donationDate),
          record.bloodGroup?.label ?? 'Not recorded',
          record.facilityName,
          ?statusLabel,
        ].join(', '),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  dateFormat.formatOrmoc(record.donationDate),
                  style: theme.typography.emphasized.titleMedium,
                ),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.softRed(isDark),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        record.bloodGroup?.label ?? 'Not recorded',
                        style: theme.typography.emphasized.labelSmall.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.badgeTextRed(isDark),
                        ),
                      ),
                    ),
                    const Gap(6),
                    const ExcludeSemantics(
                      child: Icon(Symbols.chevron_right_rounded, size: 18),
                    ),
                  ],
                ),
              ],
            ),
            const Gap(4),
            Text(record.facilityName, style: theme.textTheme.bodyMedium),
            if (statusLabel != null) ...[
              const Gap(4),
              Text(
                statusLabel,
                style: theme.typography.emphasized.labelSmall.copyWith(
                  color: AppColors.textSecondary(isDark),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
