import 'package:intl/intl.dart' show DateFormat;
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/ormoc_time.dart';
import '../../../../domain/models/donor_models.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../theme/request_detail_theme.dart';

/// Presents the donor-visible counts and request facts together.
final class RequestFulfillmentSection extends StatelessWidget {
  const RequestFulfillmentSection({super.key, required this.request});

  final DonorBloodRequest request;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final published = DateFormat.yMMMd(locale).formatOrmoc(request.publishedAt);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionHeader(l10n.requestDetailsFulfillment),
        SizedBox(height: theme.spacing.md),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _StatusCount(
                count: request.donationsOngoing,
                label: l10n.requestDetailsOngoing,
              ),
            ),
            SizedBox(width: theme.spacing.lg),
            Expanded(
              child: _StatusCount(
                count: request.unitsReadyOnSite,
                label: l10n.requestDetailsReadyOnSite,
              ),
            ),
            SizedBox(width: theme.spacing.lg),
            Expanded(
              child: _StatusCount(
                count: request.donationsNeeded,
                label: l10n.requestDetailsStillNeeded,
              ),
            ),
          ],
        ),
        SizedBox(height: theme.spacing.xxl),
        _SectionHeader(l10n.requestDetailsDetails),
        SizedBox(height: theme.spacing.md),
        _RequestFact(
          label: l10n.requestDetailsUnitsRequested,
          value: l10n.requestDetailsUnits(request.totalSlots),
        ),
        _RequestFact(label: l10n.requestDetailsDateRequested, value: published),
        _RequestFact(
          label: l10n.requestDetailsRequestStatus,
          value: request.statusLabel ?? request.status,
        ),
        _RequestFact(
          label: l10n.requestDetailsReference,
          value: request.reference,
          valueDirection: TextDirection.ltr,
        ),
      ],
    );
  }
}

final class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    return Semantics(
      header: true,
      child: Text(
        title,
        style: theme.typography.baseline.titleMedium.copyWith(
          color: theme.colorScheme.onSurface,
        ),
      ),
    );
  }
}

final class _StatusCount extends StatelessWidget {
  const _StatusCount({required this.count, required this.label});

  final int count;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            MaterialLocalizations.of(context).formatDecimal(count),
            style: RequestDetailTheme.of(context).emphasizedTitle(theme),
          ),
          SizedBox(height: theme.spacing.sm),
          Text(label, style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }
}

final class _RequestFact extends StatelessWidget {
  const _RequestFact({
    required this.label,
    required this.value,
    this.valueDirection,
  });

  final String label;
  final String value;
  final TextDirection? valueDirection;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final pageDirection = Directionality.of(context);
    return MergeSemantics(
      child: Padding(
        padding: EdgeInsetsDirectional.only(bottom: theme.spacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: Text(label, style: theme.textTheme.bodyMedium)),
            SizedBox(width: theme.spacing.md),
            Expanded(
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: Text(
                  value,
                  textDirection: valueDirection,
                  textAlign:
                      valueDirection != null && valueDirection != pageDirection
                      ? TextAlign.start
                      : TextAlign.end,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
