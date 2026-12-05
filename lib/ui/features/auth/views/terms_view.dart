import 'package:flutter/material.dart';
import 'package:material_3_expressive/material_3_expressive.dart';

import '../../../../domain/models/donor_session.dart';
import '../../../../domain/models/terms_document.dart';
import '../../../core/app_theme.dart';
import 'terms_document_body.dart';

/// R1.15: the Terms gate. It shows the official Terms and Data Privacy Notice, loaded from the server, so the donor
/// accepts the document the web shows and not a copy of it. As on the web, Accept & Continue needs the box ticked and
/// the document scrolled to its end; scrolling back up disables it again, and a line says so while the end is out of
/// view.
class TermsView extends StatefulWidget {
  const TermsView({
    super.key,
    required this.loadTerms,
    required this.onAccept,
    required this.onSignOut,
    this.isDarkMode = false,
  });

  /// Loads the official Terms; throws [AuthenticationException] with the reason it could not.
  final Future<TermsDocument> Function() loadTerms;
  final VoidCallback onAccept;
  final VoidCallback onSignOut;
  final bool isDarkMode;

  @override
  State<TermsView> createState() => _TermsViewState();
}

class _TermsViewState extends State<TermsView> {
  final _scrollController = ScrollController();
  TermsDocument? _document;
  String? _loadError;
  bool _isLoading = true;
  bool _accepted = false;
  bool _atEnd = false;

  /// How close to the bottom still counts as the end, in logical pixels.
  static const _endTolerance = 24.0;

  bool get isDarkMode => widget.isDarkMode;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_updateAtEnd);
    _load();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _loadError = null;
    });
    try {
      final document = await widget.loadTerms();
      if (!mounted) return;
      setState(() {
        _document = document;
        _isLoading = false;
      });
      WidgetsBinding.instance.addPostFrameCallback((_) => _updateAtEnd());
    } on AuthenticationException catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _loadError = error.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _loadError = 'The Terms could not be loaded. Please try again.';
      });
    }
  }

  void _updateAtEnd() {
    if (!mounted || _document == null || !_scrollController.hasClients) return;
    final position = _scrollController.position;
    final atEnd = position.maxScrollExtent - position.pixels <= _endTolerance;
    if (atEnd != _atEnd) setState(() => _atEnd = atEnd);
  }

  @override
  Widget build(BuildContext context) {
    final document = _document;
    final canAccept = document != null && _accepted && _atEnd;
    final theme = M3ETheme.of(context);

    return Scaffold(
      backgroundColor: AppColors.bg(isDarkMode),
      appBar: M3EAppBar.top(
        backgroundColor: theme.colorScheme.surfaceContainerLowest,
        title: const Text('Terms & Conditions'),
        actions: [
          M3EButton(
            onPressed: widget.onSignOut,
            style: M3EButtonStyle.text,
            child: const Text('Sign Out'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child: _content(document)),
            M3ECard(
              padding: const EdgeInsets.all(24),
              color: AppColors.card(isDarkMode),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (document != null && !_atEnd)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Text(
                        'Scroll to the end of the Terms to continue.',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary(isDarkMode),
                        ),
                      ),
                    ),
                  M3ECheckbox(
                    value: _accepted,
                    onChanged: document == null
                        ? null
                        : (value) => setState(() => _accepted = value ?? false),
                    label: const Text(
                      'I have read and agree to the Terms and Conditions.',
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: M3EButton(
                      onPressed: canAccept ? widget.onAccept : null,
                      size: M3EButtonSize.md,
                      style: M3EButtonStyle.filled,
                      child: const Text('Accept & Continue'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _content(TermsDocument? document) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (document == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _loadError ?? 'The Terms could not be loaded.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textSecondary(isDarkMode)),
              ),
              const SizedBox(height: 16),
              M3EButton(
                onPressed: _load,
                style: M3EButtonStyle.outlined,
                child: const Text('Try again'),
              ),
            ],
          ),
        ),
      );
    }
    return SingleChildScrollView(
      controller: _scrollController,
      padding: const EdgeInsets.all(24),
      child: TermsDocumentBody(document: document, isDarkMode: isDarkMode),
    );
  }
}
