import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/app_localizations.dart';
import 'settings_page.dart';
import 'settings_password_field.dart';

/// Explains an account action and asks for the donor's current password.
final class PasswordConfirmationPage extends StatefulWidget {
  const PasswordConfirmationPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.consequences,
    required this.cancelLabel,
    required this.confirmLabel,
    required this.busyLabel,
    required this.onConfirm,
    required this.isLive,
  });

  final String title;
  final String subtitle;
  final List<String> consequences;
  final String cancelLabel;
  final String confirmLabel;
  final String busyLabel;
  final bool isLive;

  /// Returns the refusal message or null after the session has changed.
  final Future<String?> Function(String password) onConfirm;

  @override
  State<PasswordConfirmationPage> createState() =>
      _PasswordConfirmationPageState();
}

class _PasswordConfirmationPageState extends State<PasswordConfirmationPage> {
  final _form = GlobalKey<FormState>();
  final _password = TextEditingController();
  bool _obscure = true;
  bool _isSubmitting = false;
  String? _error;

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_isSubmitting || _form.currentState?.validate() != true) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _isSubmitting = true;
      _error = null;
    });
    final error = await widget.onConfirm(_password.text);
    if (!mounted) return;
    if (error == null) {
      Navigator.of(context).popUntil((route) => route.isFirst);
      return;
    }
    setState(() {
      _isSubmitting = false;
      _error = error;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = M3ETheme.of(context);
    return SettingsPage(
      title: widget.title,
      subtitle: widget.subtitle,
      canGoBack: !_isSubmitting,
      body: SingleChildScrollView(
        padding: const EdgeInsetsDirectional.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            M3ECard(
              variant: M3ECardVariant.filled,
              color: theme.colorScheme.surface,
              padding: const EdgeInsetsDirectional.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8,
                children: [
                  if (!widget.isLive) Text(l10n.settingsDemoAccountAction),
                  for (final consequence in widget.consequences)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 8,
                      children: [
                        const ExcludeSemantics(child: Text('•')),
                        Expanded(child: Text(consequence)),
                      ],
                    ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Form(
              key: _form,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: AutofillGroup(
                onDisposeAction: AutofillContextAction.cancel,
                child: SettingsPasswordField(
                  controller: _password,
                  label: l10n.settingsCurrentPassword,
                  requiredMessage: l10n.settingsCurrentPasswordRequired,
                  enabled: !_isSubmitting,
                  obscureText: _obscure,
                  error: _error,
                  onToggleVisibility: () =>
                      setState(() => _obscure = !_obscure),
                  onChanged: () {
                    if (_error != null) setState(() => _error = null);
                  },
                  onSubmit: _submit,
                ),
              ),
            ),
            const SizedBox(height: 16),
            M3EButton(
              onPressed: _isSubmitting ? null : _submit,
              child: Text(
                _isSubmitting ? widget.busyLabel : widget.confirmLabel,
              ),
            ),
            const SizedBox(height: 8),
            M3EButton(
              onPressed: _isSubmitting
                  ? null
                  : () => Navigator.of(context).pop(),
              style: M3EButtonStyle.text,
              child: Text(widget.cancelLabel),
            ),
          ],
        ),
      ),
    );
  }
}
