import 'package:material_ui/material_ui.dart';

import '../features/auth/view_models/code_entry.dart';
import 'app_theme.dart';

/// The six boxes a verification code is typed or pasted into (R1.13), as the sign-in screen has them: one digit to a
/// box, a pasted code spread over all six, and the last digit, typed or pasted, handing the whole code over at once.
///
/// It holds no state a screen needs: to empty the boxes after a refused code, give it a new [key].
final class CodeBoxes extends StatefulWidget {
  const CodeBoxes({
    super.key,
    required this.onComplete,
    this.onChanged,
    this.enabled = true,
    this.autofocus = true,
  });

  /// Called with the six digits the moment the last box is filled.
  final ValueChanged<String> onComplete;

  /// Called on every change, so the screen can clear an earlier error.
  final VoidCallback? onChanged;
  final bool enabled;
  final bool autofocus;

  @override
  State<CodeBoxes> createState() => _CodeBoxesState();
}

class _CodeBoxesState extends State<CodeBoxes> {
  final _controllers = List.generate(
    codeLength,
    (_) => TextEditingController(),
  );
  final _focusNodes = List.generate(codeLength, (_) => FocusNode());

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _onChanged(String value, int index) {
    widget.onChanged?.call();

    // One typed digit stays in its box; a pasted code (or part of one) is spread over the boxes.
    final next = placeCodeDigits(
      current: [for (final c in _controllers) c.text],
      input: value,
      index: index,
    );
    for (var i = 0; i < codeLength; i++) {
      if (_controllers[i].text != next[i]) {
        _controllers[i].value = TextEditingValue(
          text: next[i],
          selection: TextSelection.collapsed(offset: next[i].length),
        );
      }
    }
    if (value.isNotEmpty) {
      _focusNodes[focusAfter(input: value, index: index)].requestFocus();
    }
    if (isCodeComplete(next)) widget.onComplete(next.join());
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(codeLength, (index) {
        return SizedBox(
          width: 45,
          child: TextField(
            controller: _controllers[index],
            focusNode: _focusNodes[index],
            autofocus: widget.autofocus && index == 0,
            textAlign: TextAlign.center,
            keyboardType: TextInputType.number,
            // No length limit: a pasted code arrives whole and is spread over the boxes. The formatter keeps each box
            // to one digit when typing.
            inputFormatters: [CodeBoxFormatter()],
            enabled: widget.enabled,
            autofillHints: index == 0
                ? const [AutofillHints.oneTimeCode]
                : null,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            decoration: InputDecoration(
              // The box is 45 wide: the field's usual side padding left no room for the digit.
              contentPadding: const EdgeInsets.symmetric(vertical: 16),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.border(isDark)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: AppColors.primaryRed,
                  width: 2,
                ),
              ),
            ),
            onChanged: (value) => _onChanged(value, index),
          ),
        );
      }),
    );
  }
}
