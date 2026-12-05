import 'package:flutter/material.dart';
import 'package:material_3_expressive/material_3_expressive.dart';

import '../../../core/app_theme.dart';
import '../view_models/code_entry.dart';

import 'package:material_symbols_icons/symbols.dart';

class OtpView extends StatefulWidget {
  const OtpView({
    super.key,
    required this.onVerify,
    required this.onCancel,
    this.reason,
    this.onCodeChanged,
    this.errorMessage,
    this.isSubmitting = false,
    this.isDarkMode = false,
  });

  final ValueChanged<String> onVerify;
  final VoidCallback onCancel;
  final String? reason;
  final VoidCallback? onCodeChanged;
  final String? errorMessage;
  final bool isSubmitting;
  final bool isDarkMode;

  @override
  State<OtpView> createState() => _OtpViewState();
}

class _OtpViewState extends State<OtpView> {
  final List<TextEditingController> _controllers = List.generate(
    6,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());
  bool _showCodeError = false;

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _onChanged(String value, int index) {
    if (_showCodeError) {
      setState(() => _showCodeError = false);
    }
    widget.onCodeChanged?.call();

    // One typed digit stays in its box; a pasted code (or part of one) is spread over the boxes (R1.13).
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

    // The last digit, typed or pasted, sends the code at once (a submission already under way is not repeated).
    if (isCodeComplete([for (final c in _controllers) c.text])) _submit();
  }

  void _submit() {
    if (widget.isSubmitting) return;
    final code = _controllers.map((c) => c.text).join();
    if (code.length != 6) {
      setState(() => _showCodeError = true);
      return;
    }
    widget.onVerify(code);
  }

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final isDark = widget.isDarkMode;

    return Scaffold(
      backgroundColor: AppColors.bg(isDark),
      appBar: M3EAppBar.top(
        backgroundColor: theme.colorScheme.surfaceContainerLowest,
        leading: M3EIconButton(
          variant: M3EIconButtonVariant.standard,
          semanticLabel: MaterialLocalizations.of(context).backButtonTooltip,
          icon: Icon(Icons.adaptive.arrow_back),
          onPressed: widget.onCancel,
        ),
        title: const Text('Verify Account'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.softRed(isDark),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Symbols.security_rounded,
                  color: AppColors.primaryRed,
                  size: 40,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Enter Verification Code',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.reason ??
                    'We sent a 6-digit code to your registered contact.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textSecondary(isDark),
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(6, (index) {
                  return SizedBox(
                    width: 45,
                    child: TextField(
                      controller: _controllers[index],
                      focusNode: _focusNodes[index],
                      autofocus: index == 0,
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      // No length limit: a pasted code arrives whole and is spread over the boxes. The formatter keeps
                      // each box to one digit when typing.
                      inputFormatters: [CodeBoxFormatter()],
                      enabled: !widget.isSubmitting,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                      decoration: InputDecoration(
                        // The box is 45 wide: the field's usual side padding left no room for the digit, which scrolled
                        // sideways and showed cut off.
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 16,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppColors.border(isDark),
                          ),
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
              ),
              const SizedBox(height: 24),
              if (_showCodeError || widget.errorMessage != null)
                Semantics(
                  liveRegion: true,
                  child: Text(
                    widget.errorMessage ?? 'Enter all six digits to continue.',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.primaryRed,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              const SizedBox(height: 16),
              Text(
                'The code is valid for five minutes. If it expires, return to sign in to request a new code.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textSecondary(isDark),
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: M3EButton(
                  onPressed: widget.isSubmitting ? null : _submit,
                  size: M3EButtonSize.md,
                  style: M3EButtonStyle.filled,
                  child: widget.isSubmitting
                      ? const M3ELoadingIndicator(size: 24, color: Colors.white)
                      : const Text('Verify & Sign In'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
