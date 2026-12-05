import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/platform/clipboard.dart';
import '../../../../core/platform/link_opener.dart';
import '../../../../l10n/app_localizations.dart';
import '../view_models/request_share_links.dart';

/// Shares the public progress page for a published, open blood request.
final class RequestShareSheet extends StatefulWidget {
  const RequestShareSheet._({
    required this.publicHost,
    required this.onCopy,
    required this.onShare,
  });

  /// Opens the share actions using the two destinations from [links].
  static Future<void> show(
    BuildContext context, {
    required RequestShareLinks links,
  }) async {
    await M3EBottomSheet.show<void>(
      context,
      theme: M3EBottomSheetTheme.defaults.copyWith(
        colors: M3EBottomSheetColors(
          containerColor: M3ETheme.of(context).colorScheme.surface,
        ),
      ),
      initialValue: M3EBottomSheetValue.expanded,
      builder: (context) => RequestShareSheet._(
        publicHost: links.publicPage.host,
        onCopy: () => copyTextToClipboard(links.publicPage.toString()),
        onShare: () => openExternalLink(links.facebook),
      ),
    );
  }

  final String publicHost;
  final Future<bool> Function() onCopy;
  final Future<bool> Function() onShare;

  @override
  State<RequestShareSheet> createState() => _RequestShareSheetState();
}

enum _ShareFeedback { copied, copyFailed, shareFailed }

final class _RequestShareSheetState extends State<RequestShareSheet> {
  _ShareFeedback? _feedback;

  Future<void> _copy() async {
    final copied = await widget.onCopy();
    if (!mounted) return;
    setState(() {
      _feedback = copied ? _ShareFeedback.copied : _ShareFeedback.copyFailed;
    });
  }

  Future<void> _share() async {
    final opened = await widget.onShare();
    if (!mounted) return;
    setState(() => _feedback = opened ? null : _ShareFeedback.shareFailed);
  }

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final close = MaterialLocalizations.of(context).closeButtonTooltip;
    final feedback = switch (_feedback) {
      _ShareFeedback.copied => l10n.requestDetailsPublicLinkCopied,
      _ShareFeedback.copyFailed => l10n.requestDetailsPublicLinkCopyFailed,
      _ShareFeedback.shareFailed => l10n.requestDetailsShareFailed,
      null => null,
    };

    return SingleChildScrollView(
      primary: true,
      padding: EdgeInsetsDirectional.fromSTEB(
        theme.spacing.xl,
        theme.spacing.sm,
        theme.spacing.xl,
        theme.spacing.xl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    l10n.requestDetailsShare,
                    style: theme.typography.emphasized.headlineSmall,
                  ),
                ),
              ),
              M3EIconButton(
                tooltip: close,
                semanticLabel: close,
                icon: const ExcludeSemantics(
                  child: Icon(Symbols.close_rounded),
                ),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
          SizedBox(height: theme.spacing.md),
          M3EListItem(
            leading: ExcludeSemantics(
              child: Icon(
                Symbols.language_rounded,
                color: theme.colorScheme.primary,
              ),
            ),
            headline: l10n.requestDetailsPublicPage,
            supportingText: widget.publicHost,
          ),
          SizedBox(height: theme.spacing.lg),
          M3EButton(
            size: M3EButtonSize.md,
            icon: const ExcludeSemantics(
              child: Icon(Symbols.content_copy_rounded),
            ),
            label: Text(l10n.requestDetailsCopyPublicLink),
            onPressed: _copy,
          ),
          SizedBox(height: theme.spacing.sm),
          M3EButton(
            size: M3EButtonSize.md,
            style: M3EButtonStyle.outlined,
            icon: const ExcludeSemantics(child: Icon(Symbols.share_rounded)),
            label: Text(l10n.requestDetailsShareFacebook),
            onPressed: _share,
          ),
          if (feedback != null) ...[
            SizedBox(height: theme.spacing.md),
            Semantics(
              liveRegion: true,
              child: Text(
                feedback,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: _feedback == _ShareFeedback.copied
                      ? theme.colorScheme.onSurfaceVariant
                      : theme.colorScheme.error,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
