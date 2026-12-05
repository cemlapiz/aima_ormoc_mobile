import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/request_feed.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../theme/request_detail_theme.dart';
import '../../../core/donor_qr_widget.dart';
import '../view_models/request_detail_notifier.dart';
import '../view_models/request_share_links.dart';
import 'request_share_sheet.dart';
import 'request_summary_sheet.dart';

import 'package:material_symbols_icons/symbols.dart';

/// Shares the detail read with the body so the app bar reflects the loaded request.
final class RequestDetailsPage extends ConsumerWidget {
  const RequestDetailsPage({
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

  void _close(BuildContext context) => Navigator.of(context).pop();

  void _showQrSheet(BuildContext context) {
    final theme = M3ETheme.of(context);
    final l10n = AppLocalizations.of(context)!;
    M3EBottomSheet.show<void>(
      context,
      showDragHandle: true,
      initialValue: M3EBottomSheetValue.expanded,
      builder: (context) => Material(
        color: Colors.transparent,
        child: SingleChildScrollView(
          primary: true,
          padding: EdgeInsetsDirectional.fromSTEB(
            theme.spacing.xl,
            theme.spacing.sm,
            theme.spacing.xl,
            theme.spacing.xxl,
          ),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.requestDetailsQrTitle,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall,
                ),
                SizedBox(height: theme.spacing.sm),
                Text(
                  l10n.requestDetailsQrDescription,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                SizedBox(height: theme.spacing.xl),
                Center(
                  child: DonorQrWidget(
                    donorId: summary.reference,
                    label: l10n.requestDetailsQrTitle,
                    size: 210,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final surface = M3ETheme.of(context).colorScheme.surface;
    final l10n = AppLocalizations.of(context)!;
    final details = ref.watch(
      requestDetailProvider((
        repository: repository,
        reference: summary.reference,
      )),
    );
    final shareLinks = RequestShareLinks.fromShareUrl(details.value?.shareUrl);

    return Scaffold(
      backgroundColor: surface,
      appBar: M3EAppBar.top(
        backgroundColor: surface,
        leading: M3EIconButton(
          variant: M3EIconButtonVariant.standard,
          semanticLabel: MaterialLocalizations.of(context).backButtonTooltip,
          icon: Icon(Icons.adaptive.arrow_back),
          onPressed: () => _close(context),
        ),
        title: Text(l10n.requestDetailsTitle),
        safeArea: true,
        actions: [
          M3EIconButton(
            variant: M3EIconButtonVariant.standard,
            tooltip: l10n.requestDetailsQr,
            semanticLabel: l10n.requestDetailsQr,
            icon: const Icon(Symbols.qr_code_2_rounded),
            onPressed: () => _showQrSheet(context),
          ),
          M3EIconButton(
            variant: M3EIconButtonVariant.standard,
            tooltip: l10n.requestDetailsShare,
            semanticLabel: l10n.requestDetailsShare,
            icon: const Icon(Symbols.share_rounded),
            onPressed: shareLinks == null
                ? null
                : () => RequestShareSheet.show(context, links: shareLinks),
          ),
        ],
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: RequestDetailTheme.of(context).maxContentWidth,
          ),
          child: RequestSummarySheet(
            repository: repository,
            summary: summary,
            donorBloodType: donorBloodType,
            onGone: onGone,
          ),
        ),
      ),
    );
  }
}
