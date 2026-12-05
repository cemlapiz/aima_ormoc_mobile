import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/network/api_errors.dart';
import '../../../../l10n/app_localizations.dart';
import 'settings_page.dart';
import 'settings_password_field.dart';

/// R1.8: lets the donor change their password while keeping this session.
final class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key, required this.onChange});

  /// Returns a success message or throws [ApiActionException] with field errors.
  final Future<String> Function({
    required String currentPassword,
    required String newPassword,
    required String confirmation,
  })
  onChange;

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final _form = GlobalKey<FormState>();
  final _current = TextEditingController();
  final _new = TextEditingController();
  final _confirm = TextEditingController();
  bool _obscure = true;
  bool _isSubmitting = false;
  String? _message;
  Map<String, String> _fieldErrors = {};
  String? _error;

  @override
  void dispose() {
    _current.dispose();
    _new.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_isSubmitting || _form.currentState?.validate() != true) return;
    final l10n = AppLocalizations.of(context)!;
    FocusScope.of(context).unfocus();
    setState(() {
      _isSubmitting = true;
      _fieldErrors = {};
      _error = null;
    });
    try {
      final message = await widget.onChange(
        currentPassword: _current.text,
        newPassword: _new.text,
        confirmation: _confirm.text,
      );
      if (!mounted) return;
      _current.clear();
      _new.clear();
      _confirm.clear();
      setState(() => _message = message);
    } on ApiActionException catch (error) {
      if (!mounted) return;
      setState(() {
        _fieldErrors = error.fields;
        _error = error.fields.isEmpty ? error.message : null;
      });
    } catch (_) {
      if (mounted) setState(() => _error = l10n.settingsPasswordFailed);
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  void _clearErrors() {
    if (_fieldErrors.isEmpty && _error == null) return;
    setState(() {
      _fieldErrors = {};
      _error = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = M3ETheme.of(context);
    final message = _message;
    return SettingsPage(
      title: l10n.settingsChangePassword,
      subtitle: l10n.settingsPasswordSubtitle,
      canGoBack: !_isSubmitting,
      body: ListView(
        padding: const EdgeInsetsDirectional.all(16),
        children: [
          M3ECard(
            variant: M3ECardVariant.filled,
            color: theme.colorScheme.surface,
            padding: const EdgeInsetsDirectional.all(16),
            child: message == null
                ? _ChangePasswordForm(
                    form: _form,
                    current: _current,
                    newPassword: _new,
                    confirmation: _confirm,
                    obscure: _obscure,
                    isSubmitting: _isSubmitting,
                    fieldErrors: _fieldErrors,
                    error: _error,
                    onToggleVisibility: () =>
                        setState(() => _obscure = !_obscure),
                    onChanged: _clearErrors,
                    onSubmit: _submit,
                  )
                : Semantics(liveRegion: true, child: Text(message)),
          ),
          if (message != null) ...[
            const SizedBox(height: 16),
            M3EButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.settingsDone),
            ),
          ],
        ],
      ),
    );
  }
}

final class _ChangePasswordForm extends StatelessWidget {
  const _ChangePasswordForm({
    required this.form,
    required this.current,
    required this.newPassword,
    required this.confirmation,
    required this.obscure,
    required this.isSubmitting,
    required this.fieldErrors,
    required this.error,
    required this.onToggleVisibility,
    required this.onChanged,
    required this.onSubmit,
  });

  final GlobalKey<FormState> form;
  final TextEditingController current;
  final TextEditingController newPassword;
  final TextEditingController confirmation;
  final bool obscure;
  final bool isSubmitting;
  final Map<String, String> fieldErrors;
  final String? error;
  final VoidCallback onToggleVisibility;
  final VoidCallback onChanged;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = M3ETheme.of(context);
    return Form(
      key: form,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: AutofillGroup(
        onDisposeAction: AutofillContextAction.cancel,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            Text(l10n.settingsPasswordRequirements),
            SettingsPasswordField(
              controller: current,
              label: l10n.settingsCurrentPassword,
              requiredMessage: l10n.settingsCurrentPasswordRequired,
              enabled: !isSubmitting,
              obscureText: obscure,
              error: fieldErrors['current_password'],
              onToggleVisibility: onToggleVisibility,
              onChanged: onChanged,
            ),
            SettingsPasswordField(
              controller: newPassword,
              label: l10n.settingsNewPassword,
              requiredMessage: l10n.settingsNewPasswordRequired,
              enabled: !isSubmitting,
              obscureText: obscure,
              isNewPassword: true,
              error: fieldErrors['password'],
              onChanged: onChanged,
            ),
            SettingsPasswordField(
              controller: confirmation,
              label: l10n.settingsConfirmPassword,
              requiredMessage: l10n.settingsConfirmPasswordRequired,
              enabled: !isSubmitting,
              obscureText: obscure,
              isNewPassword: true,
              error: fieldErrors['password_confirmation'],
              onChanged: onChanged,
              onSubmit: onSubmit,
            ),
            if (error case final message?)
              Semantics(
                liveRegion: true,
                child: Text(
                  message,
                  style: TextStyle(color: theme.colorScheme.error),
                ),
              ),
            M3EButton(
              onPressed: isSubmitting ? null : onSubmit,
              child: Text(
                isSubmitting
                    ? l10n.settingsChangingPassword
                    : l10n.settingsChangePassword,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
