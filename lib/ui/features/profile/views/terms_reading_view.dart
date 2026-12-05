import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/terms_document.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/app_theme.dart';
import '../../auth/views/terms_document_body.dart';
import 'settings_page.dart';

/// R1.15, D26: the official Terms and Data Privacy Notice, read again after they were accepted. It is the document the
/// sign-in gate shows, from the same server text, without the checkbox and the Accept button. The location consent
/// opens it at [initialAnchor] (the Data Privacy Notice), as the web's link does; an anchor the document does not have
/// opens it at the top.
class TermsReadingView extends StatefulWidget {
  const TermsReadingView({
    super.key,
    required this.repository,
    this.initialAnchor,
  });

  final DonorRepository repository;

  /// A heading's id (`part-b--data-privacy-notice`) to scroll to once the document is shown.
  final String? initialAnchor;

  @override
  State<TermsReadingView> createState() => _TermsReadingViewState();
}

class _TermsReadingViewState extends State<TermsReadingView> {
  late Future<TermsDocument> _terms;
  final _anchorKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _terms = widget.repository.loadTerms();
  }

  void _reload() {
    setState(() => _terms = widget.repository.loadTerms());
  }

  /// Scrolls to the requested section once it is on screen; does nothing when the document has no such section.
  void _scrollToAnchor(TermsDocument document) {
    final anchor = widget.initialAnchor;
    if (anchor == null || document.blockWithAnchor(anchor) == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final target = _anchorKey.currentContext;
      if (target != null && mounted) {
        Scrollable.ensureVisible(target, alignment: 0.02);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final theme = M3ETheme.of(context);

    return SettingsPage(
      title: l10n.settingsTerms,
      subtitle: l10n.settingsTermsSubtitle,
      body: FutureBuilder<TermsDocument>(
        future: _terms,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: M3ELoadingIndicator(size: 32));
          }
          final document = snapshot.data;
          if (snapshot.hasError || document == null) {
            return Center(
              child: Padding(
                padding: const EdgeInsetsDirectional.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l10n.settingsTermsLoadFailed,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary(isDark),
                      ),
                    ),
                    const SizedBox(height: 16),
                    M3EButton(
                      onPressed: _reload,
                      style: M3EButtonStyle.outlined,
                      child: Text(l10n.settingsRetry),
                    ),
                  ],
                ),
              ),
            );
          }
          _scrollToAnchor(document);
          return SingleChildScrollView(
            padding: const EdgeInsetsDirectional.all(16),
            child: TermsDocumentBody(
              document: document,
              isDarkMode: isDark,
              anchor: widget.initialAnchor,
              anchorKey: _anchorKey,
            ),
          );
        },
      ),
    );
  }
}
