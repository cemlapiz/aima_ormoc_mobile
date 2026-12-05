import 'package:flutter/material.dart';

import '../../../../domain/models/terms_document.dart';
import '../../../core/app_theme.dart';

/// Draws the official Terms (R1.15) from the blocks the server sends: headings, paragraphs with bold, italic and
/// links, list items at their depth, quotations, rules and tables. Nothing here is the app's own wording.
class TermsDocumentBody extends StatelessWidget {
  const TermsDocumentBody({
    super.key,
    required this.document,
    required this.isDarkMode,
    this.anchor,
    this.anchorKey,
  });

  final TermsDocument document;
  final bool isDarkMode;

  /// A heading to mark with [anchorKey], so the screen can scroll to it (D26).
  final String? anchor;
  final GlobalKey? anchorKey;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final block in document.blocks)
          if (anchor != null &&
              anchorKey != null &&
              block.type == TermsBlockType.heading &&
              block.anchor == anchor)
            KeyedSubtree(key: anchorKey, child: _block(context, block))
          else
            _block(context, block),
      ],
    );
  }

  Color get _text => AppColors.text(isDarkMode);
  Color get _muted => AppColors.textSecondary(isDarkMode);

  Widget _block(BuildContext context, TermsBlock block) {
    switch (block.type) {
      case TermsBlockType.heading:
        return Padding(
          padding: EdgeInsets.only(top: block.level <= 2 ? 24 : 16, bottom: 8),
          child: _rich(
            block.spans,
            TextStyle(
              fontSize: switch (block.level) {
                1 => 24,
                2 => 20,
                3 => 17,
                _ => 15,
              },
              fontWeight: FontWeight.bold,
              height: 1.3,
              color: _text,
            ),
          ),
        );
      case TermsBlockType.paragraph:
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _rich(
            block.spans,
            TextStyle(fontSize: 14, height: 1.5, color: _text),
          ),
        );
      case TermsBlockType.listItem:
        return Padding(
          padding: EdgeInsets.only(left: 16.0 * block.level, bottom: 6),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 24,
                child: Text(
                  block.ordered ? '${block.number ?? ''}.' : '•',
                  style: TextStyle(fontSize: 14, height: 1.5, color: _muted),
                ),
              ),
              Expanded(
                child: _rich(
                  block.spans,
                  TextStyle(fontSize: 14, height: 1.5, color: _text),
                ),
              ),
            ],
          ),
        );
      case TermsBlockType.quote:
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.only(left: 12),
          decoration: const BoxDecoration(
            border: Border(
              left: BorderSide(color: AppColors.primaryRed, width: 3),
            ),
          ),
          child: _rich(
            block.spans,
            TextStyle(
              fontSize: 14,
              height: 1.5,
              fontStyle: FontStyle.italic,
              color: _muted,
            ),
          ),
        );
      case TermsBlockType.rule:
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Divider(height: 1, color: _muted.withValues(alpha: 0.4)),
        );
      case TermsBlockType.table:
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: _table(block),
        );
    }
  }

  /// A table can be wider than a phone, so it scrolls sideways on its own; the page still scrolls down.
  Widget _table(TermsBlock block) {
    final columns = block.rows.fold<int>(
      0,
      (most, row) => row.cells.length > most ? row.cells.length : most,
    );
    if (columns == 0) return const SizedBox.shrink();
    const columnWidth = 168.0;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Table(
        defaultColumnWidth: const FixedColumnWidth(columnWidth),
        border: TableBorder.all(color: _muted.withValues(alpha: 0.4)),
        children: [
          for (final row in block.rows)
            TableRow(
              decoration: row.header
                  ? BoxDecoration(color: _muted.withValues(alpha: 0.12))
                  : null,
              children: [
                for (var i = 0; i < columns; i++)
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: i < row.cells.length
                        ? _rich(
                            row.cells[i],
                            TextStyle(
                              fontSize: 13,
                              height: 1.4,
                              fontWeight: row.header ? FontWeight.bold : null,
                              color: _text,
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _rich(List<TermsSpan> spans, TextStyle base) {
    return Text.rich(
      TextSpan(
        style: base,
        children: [
          for (final span in spans)
            TextSpan(
              text: span.text,
              style: TextStyle(
                fontWeight: span.bold ? FontWeight.w700 : null,
                fontStyle: span.italic ? FontStyle.italic : null,
                // The app has no way to open a link yet, so a link is only marked, not tappable.
                decoration: span.isExternalLink
                    ? TextDecoration.underline
                    : null,
              ),
            ),
        ],
      ),
    );
  }
}
