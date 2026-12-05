/// The official Terms and Data Privacy Notice (R1.15) as the app draws them: the server sends the document as flat
/// blocks, so the app shows what the web shows without a Markdown engine of its own.
class TermsDocument {
  const TermsDocument({required this.version, required this.blocks});

  /// A short name for this exact text; it changes when the Terms change.
  final String version;
  final List<TermsBlock> blocks;

  /// The heading with this id (the web page's own id for it), or null when the document has none, so a link to a
  /// section that was renamed opens the Terms at the top instead of failing.
  TermsBlock? blockWithAnchor(String? anchor) {
    if (anchor == null || anchor.isEmpty) return null;
    for (final block in blocks) {
      if (block.type == TermsBlockType.heading && block.anchor == anchor) {
        return block;
      }
    }
    return null;
  }
}

enum TermsBlockType {
  heading,
  paragraph,
  listItem,
  quote,
  rule,
  table;

  /// A block type the app does not know yet reads as a paragraph, so a newer server cannot hide text from the donor.
  static TermsBlockType parse(String value) => switch (value) {
    'heading' => heading,
    'list_item' => listItem,
    'quote' => quote,
    'rule' => rule,
    'table' => table,
    _ => paragraph,
  };
}

class TermsBlock {
  const TermsBlock({
    required this.type,
    this.level = 0,
    this.ordered = false,
    this.number,
    this.spans = const [],
    this.rows = const [],
    this.anchor,
  });

  final TermsBlockType type;

  /// A heading's level (1 to 6) or a list item's depth (0 is the top).
  final int level;
  final bool ordered;
  final int? number;
  final List<TermsSpan> spans;
  final List<TermsRow> rows;

  /// A heading's id on the web page; null for any other block.
  final String? anchor;
}

/// A run of text with one style.
class TermsSpan {
  const TermsSpan({
    required this.text,
    this.bold = false,
    this.italic = false,
    this.href,
  });

  final String text;
  final bool bold;
  final bool italic;

  /// A web or mail address, or `#section` within the document.
  final String? href;

  /// Whether the text should read as a link; the document's own `#section` anchors do not.
  bool get isExternalLink => href != null && !href!.startsWith('#');
}

class TermsRow {
  const TermsRow({required this.header, required this.cells});

  final bool header;
  final List<List<TermsSpan>> cells;
}
