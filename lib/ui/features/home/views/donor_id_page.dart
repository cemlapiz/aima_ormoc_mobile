import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart' show RenderRepaintBoundary;
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/platform/image_saver.dart';
import '../../../../core/platform/image_sharer.dart';
import '../../../../core/platform/screen_brightness.dart';
import '../../../../domain/models/donor_session.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/donor_qr_widget.dart';
import '../../../core/top_alert.dart';
import 'home_header_background.dart';

import 'package:material_symbols_icons/symbols.dart';

/// The donor's permanent ID as its own page (GCash-style My QR).
///
/// Staff scan the QR at intake; the two actions keep a copy for a visit with
/// no signal.
final class DonorIdPage extends StatefulWidget {
  const DonorIdPage({super.key, required this.session});

  final DonorSession session;

  /// Pushes the page above the current screen.
  static void show(BuildContext context, {required DonorSession session}) {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(builder: (_) => DonorIdPage(session: session)),
    );
  }

  @override
  State<DonorIdPage> createState() => _DonorIdPageState();
}

final class _DonorIdPageState extends State<DonorIdPage> {
  static final _maskableCharacter = RegExp('[^-]');

  final _card = GlobalKey();

  String get _maskedId {
    final id = widget.session.donorId;
    const visibleEdgeLength = 4;
    final start = id.length > visibleEdgeLength * 2 ? visibleEdgeLength : 0;
    final end = id.length - start;
    final middle = id.substring(start, end);
    return id.replaceRange(
      start,
      end,
      middle.replaceAll(_maskableCharacter, '•'),
    );
  }

  @override
  void initState() {
    super.initState();
    // A dim screen is the usual reason a counter scanner fails.
    unawaited(boostScreenBrightness());
  }

  @override
  void dispose() {
    unawaited(restoreScreenBrightness());
    super.dispose();
  }

  Future<Uint8List?> _cardPng() async {
    final boundary = _card.currentContext?.findRenderObject();
    if (boundary is! RenderRepaintBoundary) return null;
    final image = await boundary.toImage(pixelRatio: 3);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    if (data == null || !mounted) return null;
    return data.buffer.asUint8List();
  }

  Future<void> _download() async {
    final l10n = AppLocalizations.of(context)!;
    final png = await _cardPng();
    if (png == null || !mounted) return;
    final saved = await savePngToGallery(png, name: 'donor-id');
    if (!saved && mounted) {
      TopAlert.show(context, l10n.donorIdDownloadFailed, isSuccess: false);
    }
  }

  Future<void> _share() async {
    final l10n = AppLocalizations.of(context)!;
    final png = await _cardPng();
    if (png == null || !mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    final shared = await sharePng(
      png,
      fileName: 'donor-id.png',
      text: l10n.donorIdTitle,
      origin: box == null ? null : box.localToGlobal(Offset.zero) & box.size,
    );
    if (!shared && mounted) {
      TopAlert.show(context, l10n.requestDetailsShareFailed, isSuccess: false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final outlinedOnPrimary = M3EButtonDecoration(
      foregroundColor: WidgetStateProperty.all(scheme.onPrimary),
      side: WidgetStateProperty.all(BorderSide(color: scheme.onPrimary)),
    );
    return HomeHeaderBackground(
      background: scheme.primary,
      pattern: scheme.onPrimary.withValues(alpha: .14),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: M3EAppBar.top(
          automaticallyImplyLeading: true,
          backgroundColor: Colors.transparent,
          foregroundColor: scheme.onPrimary,
          title: Text(
            l10n.donorIdTitle,
            style: theme.typography.emphasized.titleLarge.copyWith(
              color: scheme.onPrimary,
            ),
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 24),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 400),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    RepaintBoundary(
                      key: _card,
                      child: M3ECard(
                        variant: M3ECardVariant.filled,
                        color: scheme.surfaceContainerLowest,
                        padding: EdgeInsetsDirectional.all(theme.spacing.lg),
                        child: Column(
                          children: [
                            _DonorIdentity(session: widget.session),
                            SizedBox(height: theme.spacing.lg),
                            DonorQrWidget(
                              donorId: widget.session.donorId,
                              displayId: _maskedId,
                              label: l10n.donorIdTitle,
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: theme.spacing.xl),
                    Wrap(
                      spacing: theme.spacing.sm,
                      runSpacing: theme.spacing.sm,
                      alignment: WrapAlignment.center,
                      children: [
                        M3EButton.outlined(
                          decoration: outlinedOnPrimary,
                          size: M3EButtonSize.md,
                          icon: const ExcludeSemantics(
                            child: Icon(Symbols.download_rounded),
                          ),
                          label: Text(l10n.donorIdDownload),
                          onPressed: _download,
                        ),
                        M3EButton.outlined(
                          decoration: outlinedOnPrimary,
                          size: M3EButtonSize.md,
                          icon: const ExcludeSemantics(
                            child: Icon(Symbols.share_rounded),
                          ),
                          label: Text(l10n.donorIdShare),
                          onPressed: _share,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

final class _DonorIdentity extends StatelessWidget {
  const _DonorIdentity({required this.session});

  final DonorSession session;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final scheme = theme.colorScheme;
    return Column(
      children: [
        ExcludeSemantics(
          child: Container(
            width: 48,
            height: 48,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: scheme.primary,
              shape: BoxShape.circle,
            ),
            child: Text(
              session.bloodType,
              style: theme.typography.emphasized.titleMedium.copyWith(
                color: scheme.onPrimary,
              ),
            ),
          ),
        ),
        SizedBox(height: theme.spacing.sm),
        Text(
          session.displayName,
          textAlign: TextAlign.center,
          style: theme.typography.emphasized.titleMedium,
        ),
        if (session.email.isNotEmpty)
          Text(
            session.email,
            textDirection: TextDirection.ltr,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
      ],
    );
  }
}
