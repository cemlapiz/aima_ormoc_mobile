import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/donor_repository.dart';
import '../../../../l10n/app_localizations.dart';
import 'home_requests_feedback.dart';

/// Keeps a directory read failure distinct from a successful empty response.
class DirectoryFeedback extends StatelessWidget {
  const DirectoryFeedback({
    super.key,
    required this.status,
    required this.loadingLabel,
    required this.errorLabel,
    required this.emptyLabel,
    required this.onRetry,
  });

  final DirectoryStatus status;
  final String loadingLabel;
  final String errorLabel;
  final String emptyLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => switch (status) {
    DirectoryStatus.loading => HomeRequestsSkeleton(label: loadingLabel),
    DirectoryStatus.failed => HomeRequestsFeedback(
      message: errorLabel,
      actionLabel: AppLocalizations.of(context)!.retry,
      onAction: onRetry,
    ),
    DirectoryStatus.ready => M3ECard(
      variant: M3ECardVariant.filled,
      padding: const EdgeInsetsDirectional.all(16),
      child: Text(emptyLabel, style: M3ETheme.of(context).textTheme.bodyMedium),
    ),
  };
}
