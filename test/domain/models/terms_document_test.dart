import 'package:aima_ormoc_mobile/domain/models/terms_document.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Terms document (R1.15)', () {
    test('a block type the app does not know reads as a paragraph, so no text is hidden', () {
      expect(TermsBlockType.parse('callout'), TermsBlockType.paragraph);
      expect(TermsBlockType.parse('list_item'), TermsBlockType.listItem);
    });

    test(
      'only a real address reads as a link, not the document\'s own anchors',
      () {
        expect(
          const TermsSpan(
            text: 'x',
            href: 'https://example.test',
          ).isExternalLink,
          isTrue,
        );
        expect(
          const TermsSpan(text: 'x', href: '#2-your-account').isExternalLink,
          isFalse,
        );
        expect(const TermsSpan(text: 'x').isExternalLink, isFalse);
      },
    );

    test('a link to a section finds the heading by the web\'s id, and a missing one finds nothing (D26)', () {
      const privacy = TermsBlock(
        type: TermsBlockType.heading,
        level: 1,
        anchor: 'part-b--data-privacy-notice',
      );
      const document = TermsDocument(
        version: 'v1',
        blocks: [
          TermsBlock(type: TermsBlockType.paragraph),
          privacy,
          TermsBlock(type: TermsBlockType.paragraph, anchor: 'not-a-heading'),
        ],
      );

      expect(
        document.blockWithAnchor('part-b--data-privacy-notice'),
        same(privacy),
      );
      expect(document.blockWithAnchor('part-c-renamed'), isNull);
      expect(document.blockWithAnchor('not-a-heading'), isNull);
      expect(document.blockWithAnchor(null), isNull);
    });
  });
}
