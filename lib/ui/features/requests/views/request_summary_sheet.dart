import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/request_feed.dart';
import '../../../../l10n/app_localizations.dart';
import '../view_models/request_detail_notifier.dart';
import 'request_detail_sheet.dart';
import 'request_need_hero.dart';

/// Opens with the tapped aggregate while fresh donor-specific details load.
class RequestSummarySheet extends ConsumerWidget {
  const RequestSummarySheet({
    super.key,
    required this.repository,
    required this.summary,
    required this.donorBloodType,
    this.onGone,
  });

  final DonorRepository repository;
  final RequestSummary summary;
  final String donorBloodType;
  final VoidCallback? onGone;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = requestDetailProvider((
      repository: repository,
      reference: summary.reference,
    ));
    ref.listen(provider, (_, next) {
      if (next case AsyncData(value: null)) onGone?.call();
    });
    final details = ref.watch(provider);
    final l10n = AppLocalizations.of(context)!;
    return details.when(
      skipLoadingOnRefresh: false,
      loading: () => _RequestDetailsLoading(summary: summary),
      error: (error, _) => _RequestDetailsMessage(
        message: error == RequestDetailsFailure.invalid
            ? l10n.requestDetailsInvalid
            : l10n.requestDetailsError,
        actionLabel: l10n.retry,
        onAction: () => ref.read(provider.notifier).retry(),
      ),
      data: (request) => request == null
          ? _RequestDetailsMessage(
              message: l10n.requestDetailsGone,
              actionLabel: l10n.requestDetailsClose,
              onAction: () => Navigator.of(context).pop(),
            )
          : RequestDetailSheet(
              request: request,
              repository: repository,
              donorBloodType: donorBloodType,
            ),
    );
  }
}

class _RequestDetailsLoading extends StatefulWidget {
  const _RequestDetailsLoading({required this.summary});

  final RequestSummary summary;

  @override
  State<_RequestDetailsLoading> createState() => _RequestDetailsLoadingState();
}

class _RequestDetailsLoadingState extends State<_RequestDetailsLoading> {
  Timer? _delay;
  bool _showSkeleton = false;

  @override
  void initState() {
    super.initState();
    _delay = Timer(const Duration(milliseconds: 200), () {
      if (mounted) setState(() => _showSkeleton = true);
    });
  }

  @override
  void dispose() {
    _delay?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            RequestNeedHero(
              facilityName: widget.summary.facilityName,
              facilityLogoUrl: widget.summary.facilityLogoUrl,
              facilityInitials: widget.summary.facilityInitials,
              bloodGroup: widget.summary.bloodGroup.label,
              donationsNeeded: widget.summary.donationsNeeded,
              isEmergency: widget.summary.isEmergency,
              onHelpPressed: () => showRequestHelpSheet(context),
            ),
            SizedBox(height: theme.spacing.lg),
            Semantics(
              liveRegion: true,
              label: l10n.requestDetailsLoading,
              child: ExcludeSemantics(
                child: Opacity(
                  opacity: _showSkeleton ? 1 : 0,
                  child: const _RequestDetailsSkeleton(),
                ),
              ),
            ),
            SizedBox(height: theme.spacing.xl),
          ],
        ),
      ),
    );
  }
}

/// Reserves the detail sheet's shape while its request loads.
final class _RequestDetailsSkeleton extends StatelessWidget {
  const _RequestDetailsSkeleton();

  @override
  Widget build(BuildContext context) {
    final spacing = M3ETheme.of(context).spacing;
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        spacing.lg,
        spacing.xs,
        spacing.lg,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Expanded(child: _SkeletonBar(height: 24, widthFactor: .7)),
              SizedBox(width: spacing.md),
              const _SkeletonBar(height: 24, width: 24),
            ],
          ),
          SizedBox(height: spacing.md),
          const _SkeletonBar(height: 16, widthFactor: .72),
          SizedBox(height: spacing.sm),
          const _SkeletonBar(height: 16, widthFactor: .34),
          SizedBox(height: spacing.sm),
          const _SkeletonBar(height: 16, widthFactor: .26),
          SizedBox(height: spacing.xl),
          const _SkeletonBar(height: 20, widthFactor: .3),
          SizedBox(height: spacing.md),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < 3; i++) ...[
                if (i > 0) SizedBox(width: spacing.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const _SkeletonBar(height: 28, widthFactor: .3),
                      SizedBox(height: spacing.sm),
                      const _SkeletonBar(height: 14),
                    ],
                  ),
                ),
              ],
            ],
          ),
          SizedBox(height: spacing.xxl),
          const _SkeletonBar(height: 20, widthFactor: .22),
          SizedBox(height: spacing.md),
          for (var i = 0; i < 4; i++) ...[
            Row(
              children: [
                const Expanded(
                  child: _SkeletonBar(height: 16, widthFactor: .7),
                ),
                SizedBox(width: spacing.md),
                const Expanded(
                  child: _SkeletonBar(
                    height: 16,
                    widthFactor: .5,
                    alignment: AlignmentDirectional.centerEnd,
                  ),
                ),
              ],
            ),
            SizedBox(height: spacing.md),
          ],
        ],
      ),
    );
  }
}

final class _SkeletonBar extends StatelessWidget {
  const _SkeletonBar({
    required this.height,
    this.width,
    this.widthFactor,
    this.alignment = AlignmentDirectional.centerStart,
  });

  final double height;
  final double? width;
  final double? widthFactor;
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) {
    final bar = SizedBox(
      height: height,
      width: width,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: M3ETheme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(height / 2),
        ),
      ),
    );
    if (widthFactor == null) return bar;
    return FractionallySizedBox(
      alignment: alignment,
      widthFactor: widthFactor,
      child: bar,
    );
  }
}

class _RequestDetailsMessage extends StatelessWidget {
  const _RequestDetailsMessage({
    required this.message,
    required this.actionLabel,
    required this.onAction,
  });

  final String message;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: EdgeInsetsDirectional.all(theme.spacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Semantics(liveRegion: true, child: Text(message)),
            SizedBox(height: theme.spacing.lg),
            M3EButton(onPressed: onAction, child: Text(actionLabel)),
          ],
        ),
      ),
    );
  }
}
