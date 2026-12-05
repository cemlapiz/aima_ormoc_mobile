import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/donor_contact.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/app_theme.dart';
import '../../../core/code_boxes.dart';
import '../view_models/add_contact_view_model.dart';
import 'settings_page.dart';
import 'settings_password_field.dart';

/// R1.23: adds a contact to the donor's account, or verifies one they hold ([verifying]), with a code sent to it.
///
/// Two steps: the contact and the current password, then the code in six boxes. Closes with the contact that was added.
final class AddContactPage extends StatefulWidget {
  const AddContactPage({super.key, required this.repository, this.verifying});

  final DonorRepository repository;

  /// One of the donor's own contacts that is not verified; null when adding a new one.
  final DonorContact? verifying;

  @override
  State<AddContactPage> createState() => _AddContactPageState();
}

class _AddContactPageState extends State<AddContactPage> {
  late final AddContactViewModel _model;
  late final TextEditingController _contact;
  final _password = TextEditingController();
  bool _obscure = true;

  /// Bumped after a refused code, so the six boxes come back empty.
  int _attempt = 0;

  @override
  void initState() {
    super.initState();
    _model = AddContactViewModel(
      sendCode: widget.repository.sendContactCode,
      confirm: widget.repository.addContact,
    );
    _contact = TextEditingController(text: widget.verifying?.contact ?? '');
  }

  @override
  void dispose() {
    _model.dispose();
    _contact.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    FocusScope.of(context).unfocus();
    await _model.submitContact(_contact.text, _password.text);
    // Never kept past the send: the code step does not need it.
    if (_model.step == AddContactStep.code) _password.clear();
  }

  Future<void> _verify(String code) async {
    final added = await _model.submitCode(code);
    if (!mounted) return;
    if (added != null) {
      Navigator.of(context).pop(added);
      return;
    }
    setState(() => _attempt++);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = M3ETheme.of(context);
    return ListenableBuilder(
      listenable: _model,
      builder: (context, _) => SettingsPage(
        title: widget.verifying == null
            ? l10n.settingsAddContactTitle
            : l10n.settingsVerifyContactTitle,
        subtitle: l10n.settingsAddContactSubtitle,
        canGoBack: !_model.isBusy,
        body: ListView(
          padding: const EdgeInsetsDirectional.all(16),
          children: [
            M3ECard(
              variant: M3ECardVariant.filled,
              color: theme.colorScheme.surface,
              padding: const EdgeInsetsDirectional.all(16),
              child: _model.step == AddContactStep.contact
                  ? _contactStep(l10n)
                  : _codeStep(l10n),
            ),
          ],
        ),
      ),
    );
  }

  Widget _contactStep(AppLocalizations l10n) {
    final fields = _model.fieldErrors;
    return AutofillGroup(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16,
        children: [
          Text(l10n.settingsAddContactIntro),
          TextField(
            controller: _contact,
            // The contact being verified is the one the server expects the code for.
            enabled: !_model.isBusy && widget.verifying == null,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            autocorrect: false,
            onChanged: (_) => _model.clearErrors(),
            decoration: InputDecoration(
              labelText: l10n.settingsAddContactField,
              errorText: fields['contact'],
              border: const OutlineInputBorder(),
              errorMaxLines: 4,
              prefixIcon: const ExcludeSemantics(
                child: Icon(Symbols.alternate_email_rounded),
              ),
            ),
          ),
          SettingsPasswordField(
            controller: _password,
            label: l10n.settingsCurrentPassword,
            requiredMessage: l10n.settingsCurrentPasswordRequired,
            enabled: !_model.isBusy,
            obscureText: _obscure,
            error: fields['password'],
            onToggleVisibility: () => setState(() => _obscure = !_obscure),
            onChanged: _model.clearErrors,
            onSubmit: _send,
          ),
          Text(
            l10n.settingsAddContactPasswordHelp,
            style: M3ETheme.of(context).textTheme.bodySmall,
          ),
          if (_model.error != null) _error(_model.error!),
          M3EButton(
            onPressed: _model.isBusy ? null : _send,
            child: _model.isBusy
                ? const M3ELoadingIndicator(size: 24, color: Colors.white)
                : Text(l10n.settingsAddContactSend),
          ),
        ],
      ),
    );
  }

  Widget _codeStep(AppLocalizations l10n) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final codeError = _model.fieldErrors['code'] ?? _model.error;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 16,
      children: [
        Text(l10n.settingsAddContactSent(_model.sentTo ?? '')),
        CodeBoxes(
          key: ValueKey(_attempt),
          enabled: !_model.isBusy,
          onChanged: _model.clearErrors,
          onComplete: _verify,
        ),
        if (codeError != null) _error(codeError),
        if (_model.isBusy)
          const Center(child: M3ELoadingIndicator(size: 28))
        else
          Text(
            l10n.settingsAddContactCodeHelp,
            textAlign: TextAlign.center,
            style: M3ETheme.of(context).textTheme.bodySmall
                ?.copyWith(color: AppColors.textSecondary(isDark)),
          ),
        M3EButton(
          onPressed: _model.isBusy ? null : _model.startOver,
          style: M3EButtonStyle.text,
          child: Text(l10n.settingsAddContactStartOver),
        ),
      ],
    );
  }

  Widget _error(String message) => Semantics(
    liveRegion: true,
    child: Text(
      message,
      style: TextStyle(color: M3ETheme.of(context).colorScheme.error),
    ),
  );
}
