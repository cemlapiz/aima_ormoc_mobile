import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/app_localizations.dart';

/// Applies consistent password input, validation, and autofill across Settings.
final class SettingsPasswordField extends StatelessWidget {
  const SettingsPasswordField({
    super.key,
    required this.controller,
    required this.label,
    required this.requiredMessage,
    required this.enabled,
    required this.obscureText,
    this.error,
    this.isNewPassword = false,
    this.onToggleVisibility,
    this.onChanged,
    this.onSubmit,
  });

  final TextEditingController controller;
  final String label;
  final String requiredMessage;
  final bool enabled;
  final bool obscureText;
  final String? error;
  final bool isNewPassword;
  final VoidCallback? onToggleVisibility;
  final VoidCallback? onChanged;
  final VoidCallback? onSubmit;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return TextFormField(
      controller: controller,
      enabled: enabled,
      obscureText: obscureText,
      autocorrect: false,
      enableSuggestions: false,
      keyboardType: TextInputType.visiblePassword,
      autofillHints: [
        isNewPassword ? AutofillHints.newPassword : AutofillHints.password,
      ],
      textInputAction: onSubmit == null
          ? TextInputAction.next
          : TextInputAction.done,
      validator: (value) => value?.isNotEmpty == true ? null : requiredMessage,
      onChanged: (_) => onChanged?.call(),
      onFieldSubmitted: onSubmit == null ? null : (_) => onSubmit!(),
      decoration: InputDecoration(
        labelText: label,
        errorText: error,
        border: const OutlineInputBorder(),
        errorMaxLines: 4,
        prefixIcon: const ExcludeSemantics(child: Icon(Symbols.lock_rounded)),
        suffixIcon: onToggleVisibility == null
            ? null
            : M3EIconButton(
                variant: M3EIconButtonVariant.standard,
                semanticLabel: obscureText
                    ? l10n.settingsShowPassword
                    : l10n.settingsHidePassword,
                icon: ExcludeSemantics(
                  child: Icon(
                    obscureText
                        ? Symbols.visibility_rounded
                        : Symbols.visibility_off_rounded,
                  ),
                ),
                onPressed: enabled ? onToggleVisibility : null,
              ),
      ),
    );
  }
}
