import 'package:aima_ormoc_mobile/domain/models/help_content.dart';
import 'package:flutter_test/flutter_test.dart';

HelpContent _help() => const HelpContent(
  notice: 'General information.',
  categories: ['Eligibility', 'Donor Accounts'],
  faqs: [
    HelpFaq(
      id: 'faq-1',
      category: 'Eligibility',
      question: 'Who can donate?',
      answer: 'You must weigh at least 50 kg.',
    ),
    HelpFaq(
      id: 'faq-2',
      category: 'Eligibility',
      question: 'How often can I donate blood?',
      answer: 'Every 12 weeks (84 days).',
    ),
    HelpFaq(
      id: 'faq-3',
      category: 'Donor Accounts',
      question: 'Can I register online?',
      answer: 'No. Staff register you.',
    ),
  ],
  requirements: [],
  steps: [
    HelpStep(step: '01', phase: 'Before', title: 'a', description: 'a'),
    HelpStep(step: '02', phase: 'At the bank', title: 'b', description: 'b'),
    HelpStep(step: '03', phase: 'At the bank', title: 'c', description: 'c'),
  ],
);

void main() {
  group('HelpContent filter (R6.3), the same as the web\'s FAQ page', () {
    test('with no topic and no search, every question', () {
      expect(_help().filter().map((f) => f.id), ['faq-1', 'faq-2', 'faq-3']);
    });

    test('a topic keeps only its questions', () {
      expect(_help().filter(category: 'Eligibility').map((f) => f.id), [
        'faq-1',
        'faq-2',
      ]);
    });

    test(
      'a search finds a word in the question or the answer, whatever its case',
      () {
        expect(_help().filter(query: 'WEEKS').map((f) => f.id), ['faq-2']);
        expect(_help().filter(query: 'register').map((f) => f.id), ['faq-3']);
      },
    );

    test('a search does not bypass the topic, and a miss finds nothing', () {
      expect(
        _help().filter(category: 'Donor Accounts', query: 'weeks'),
        isEmpty,
      );
      expect(_help().filter(query: 'zzz-no-match'), isEmpty);
    });
  });

  test(
    'the steps are grouped by visit phase in the order they first appear',
    () {
      expect(_help().phases, ['Before', 'At the bank']);
    },
  );
}
