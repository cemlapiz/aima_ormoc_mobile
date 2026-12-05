import 'package:aima_ormoc_mobile/ui/features/auth/view_models/code_entry.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

TextEditingValue _at(String text, [int? cursor]) => TextEditingValue(
  text: text,
  selection: TextSelection.collapsed(offset: cursor ?? text.length),
);

void main() {
  group('Spreading a verification code over its boxes (R1.13)', () {
    const empty = ['', '', '', '', '', ''];

    test('a whole code pasted into any box fills all six from the first', () {
      expect(placeCodeDigits(current: empty, input: '482913', index: 3), [
        '4',
        '8',
        '2',
        '9',
        '1',
        '3',
      ]);
      // Spaces, dashes and other characters a code is copied with are dropped.
      expect(placeCodeDigits(current: empty, input: '482 913', index: 0), [
        '4',
        '8',
        '2',
        '9',
        '1',
        '3',
      ]);
      // More than six digits (a copied line with a stray digit) still uses the first six.
      expect(placeCodeDigits(current: empty, input: '4829135', index: 0), [
        '4',
        '8',
        '2',
        '9',
        '1',
        '3',
      ]);
    });

    test('part of a code fills from the box it was pasted into, and stops at the last box', () {
      expect(
        placeCodeDigits(
          current: ['4', '8', '', '', '', ''],
          input: '291',
          index: 2,
        ),
        ['4', '8', '2', '9', '1', ''],
      );
      expect(
        placeCodeDigits(
          current: ['1', '2', '3', '4', '', ''],
          input: '567',
          index: 4,
        ),
        ['1', '2', '3', '4', '5', '6'],
      );
    });

    test('one typed digit replaces what the box held, and emptying a box leaves the others', () {
      expect(
        placeCodeDigits(
          current: ['4', '8', '', '', '', ''],
          input: '7',
          index: 1,
        ),
        ['4', '7', '', '', '', ''],
      );
      expect(
        placeCodeDigits(
          current: ['4', '8', '2', '', '', ''],
          input: '',
          index: 1,
        ),
        ['4', '', '2', '', '', ''],
      );
    });

    test('input with no digits changes nothing but the box it came from', () {
      expect(
        placeCodeDigits(
          current: ['4', '', '', '', '', ''],
          input: 'abc',
          index: 0,
        ),
        ['', '', '', '', '', ''],
      );
    });

    test('focus moves to the box after the last digit placed, never past the last box', () {
      expect(focusAfter(input: '5', index: 0), 1);
      expect(focusAfter(input: '5', index: 5), 5);
      expect(focusAfter(input: '291', index: 2), 5);
      expect(focusAfter(input: '482913', index: 3), 5);
      expect(focusAfter(input: '29', index: 1), 3);
      // Emptying a box stays where it is.
      expect(focusAfter(input: '', index: 2), 2);
    });
  });

  group('What one code box accepts (R1.13)', () {
    final formatter = CodeBoxFormatter();

    test('only digits get in', () {
      expect(formatter.formatEditUpdate(_at(''), _at('a')).text, '');
      expect(formatter.formatEditUpdate(_at(''), _at('7')).text, '7');
    });

    test('typing over a filled box keeps the new digit, not the old one', () {
      // The cursor sits after the typed character, at the end or at the start.
      expect(formatter.formatEditUpdate(_at('4'), _at('47')).text, '7');
      expect(formatter.formatEditUpdate(_at('4'), _at('74', 1)).text, '7');
      // A letter typed over a digit leaves the digit.
      expect(formatter.formatEditUpdate(_at('4'), _at('4x')).text, '4');
    });

    test('a pasted code goes through whole, so the screen can spread it', () {
      expect(
        formatter.formatEditUpdate(_at(''), _at('482 913')).text,
        '482913',
      );
      // Pasting into a box that already holds a digit does not drag that digit into the code.
      expect(
        formatter.formatEditUpdate(_at('1'), _at('1482913')).text,
        '482913',
      );
      expect(
        formatter.formatEditUpdate(_at('1'), _at('4829131', 6)).text,
        '482913',
      );
    });
  });

  group('When the code is complete (R1.13)', () {
    test('it is complete only when all six boxes hold a digit', () {
      expect(isCodeComplete(['4', '8', '2', '9', '1', '3']), isTrue);
      expect(isCodeComplete(['4', '8', '2', '9', '1', '']), isFalse);
      expect(isCodeComplete(['', '', '', '', '', '']), isFalse);
      // A box with something other than a single digit does not count.
      expect(isCodeComplete(['4', '8', '2', '9', '1', 'x']), isFalse);
      expect(isCodeComplete(['4', '8', '2', '9', '1', '33']), isFalse);
    });
  });
}
