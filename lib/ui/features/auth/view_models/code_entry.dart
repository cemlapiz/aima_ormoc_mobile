import 'package:flutter/services.dart';

/// How many digits a verification code has, and so how many boxes the screen shows.
const codeLength = 6;

final _notDigit = RegExp(r'\D');
final _oneDigit = RegExp(r'^\d$');

/// Where the digits of [input] go when they arrive in box [index] (R1.13): typed one at a time, or pasted.
///
/// A whole code, however it was copied (with a space or a dash in it, or one stray digit too many), fills every box from
/// the first, whichever box the donor pasted into. Part of a code fills from the box it came into and stops at the last
/// box. One digit replaces what its box held, and an empty [input] empties the box and leaves the others. Returns the
/// new contents of the six boxes; [current] is not changed.
List<String> placeCodeDigits({
  required List<String> current,
  required String input,
  required int index,
}) {
  final digits = input.replaceAll(_notDigit, '');
  final next = List<String>.of(current);

  if (digits.isEmpty) {
    next[index] = '';
    return next;
  }

  if (digits.length >= codeLength) {
    for (var i = 0; i < codeLength; i++) {
      next[i] = digits[i];
    }
    return next;
  }

  for (var offset = 0; offset < digits.length; offset++) {
    if (index + offset < codeLength) next[index + offset] = digits[offset];
  }
  return next;
}

/// Whether the boxes hold a whole code: all six, each a single digit. The screen sends the code the moment this becomes
/// true, by typing the last digit or by a paste, so the donor does not have to tap the button.
bool isCodeComplete(List<String> boxes) =>
    boxes.length == codeLength && boxes.every(_oneDigit.hasMatch);

/// The box that should have the cursor after [input] arrived in box [index]: the one after the last digit placed, and
/// never past the last box. An emptied box keeps the cursor where it is.
int focusAfter({required String input, required int index}) {
  final digits = input.replaceAll(_notDigit, '');
  if (digits.isEmpty) return index;
  if (digits.length >= codeLength) return codeLength - 1;
  final next = index + digits.length;
  return next > codeLength - 1 ? codeLength - 1 : next;
}

/// What one code box accepts: digits only. Typing over a box that already holds a digit keeps the new digit, and a paste
/// goes through whole (the digits of what was pasted, nothing of what the box held), so the screen can spread it over the
/// boxes with [placeCodeDigits].
class CodeBoxFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final inserted = _insertedText(
      oldValue,
      newValue,
    ).replaceAll(_notDigit, '');
    if (inserted.isEmpty) {
      // Nothing usable was typed or pasted (a letter, a symbol): the box keeps what it had, or goes back to it.
      return newValue.text.replaceAll(_notDigit, '').isEmpty
          ? const TextEditingValue()
          : oldValue;
    }
    return TextEditingValue(
      text: inserted,
      selection: TextSelection.collapsed(offset: inserted.length),
    );
  }

  /// The text that was just put into the box: what is new in [newValue] around its cursor, without the digit the box
  /// already held. Without a usable cursor, all of [newValue].
  String _insertedText(TextEditingValue oldValue, TextEditingValue newValue) {
    final at = newValue.selection.baseOffset;
    if (at < 0 || at > newValue.text.length) return newValue.text;

    final selection = oldValue.selection;
    final replaced = selection.isValid ? selection.end - selection.start : 0;
    final length = newValue.text.length - oldValue.text.length + replaced;
    final start = at - length;
    if (length <= 0 || start < 0) return newValue.text;

    return newValue.text.substring(start, at);
  }
}
