import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../data/repositories/donor_repository.dart';
import '../../../../l10n/app_localizations.dart';
import '../view_models/current_visit_notifier.dart';
import '../view_models/visit_presentation.dart';
import 'home_card_skeleton.dart';
import 'home_requests_feedback.dart';

export 'visit_in_progress_panel.dart';

/// Reads the current visit on entry, on Home reopening, and on pull-to-refresh.
class CurrentVisitBuilder extends StatelessWidget {
  const CurrentVisitBuilder({
    super.key,
    required this.repository,
    required this.refresh,
    required this.builder,
  });

  final DonorRepository repository;
  final ValueListenable<int> refresh;
  final Widget Function(BuildContext context, VisitPresentation? visit) builder;

  @override
  Widget build(BuildContext context) => ProviderScope(
    child: _CurrentVisitRegion(
      repository: repository,
      refresh: refresh,
      builder: builder,
    ),
  );
}

class _CurrentVisitRegion extends ConsumerStatefulWidget {
  const _CurrentVisitRegion({
    required this.repository,
    required this.refresh,
    required this.builder,
  });

  final DonorRepository repository;
  final ValueListenable<int> refresh;
  final Widget Function(BuildContext context, VisitPresentation? visit) builder;

  @override
  ConsumerState<_CurrentVisitRegion> createState() =>
      _CurrentVisitRegionState();
}

class _CurrentVisitRegionState extends ConsumerState<_CurrentVisitRegion>
    with AutomaticKeepAliveClientMixin<_CurrentVisitRegion> {
  // Scrolling the header away must not dispose its visit state and refetch it.
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    widget.refresh.addListener(_refresh);
  }

  @override
  void didUpdateWidget(covariant _CurrentVisitRegion oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.refresh != widget.refresh) {
      oldWidget.refresh.removeListener(_refresh);
      widget.refresh.addListener(_refresh);
    }
  }

  @override
  void dispose() {
    widget.refresh.removeListener(_refresh);
    super.dispose();
  }

  void _refresh() {
    final locale = Localizations.localeOf(context).toLanguageTag();
    unawaited(
      ref
          .read(currentVisitProvider((widget.repository, locale)).notifier)
          .refresh(),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final snapshot = ref.watch(
      currentVisitProvider((widget.repository, locale)),
    );
    final l10n = AppLocalizations.of(context)!;
    return snapshot.when(
      skipError: snapshot.hasValue,
      loading: () => HomeCardSkeleton.visit(label: l10n.visitLoading),
      error: (_, _) => HomeRequestsFeedback(
        message: l10n.visitLoadError,
        actionLabel: l10n.retry,
        onAction: _refresh,
      ),
      data: (visit) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (snapshot.hasError)
            HomeRequestsFeedback(
              message: l10n.visitRefreshError,
              actionLabel: l10n.retry,
              onAction: _refresh,
            ),
          widget.builder(context, visit),
        ],
      ),
    );
  }
}
