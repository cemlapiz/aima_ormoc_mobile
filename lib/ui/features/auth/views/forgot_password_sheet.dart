import 'package:flutter/services.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/app_localizations.dart';
import '../view_models/forgot_password_view_model.dart';

/// R1.9: Forgot password, in the steps the web's pages have. A mobile number is texted a 6-digit code (a carrier may
/// filter a link in a text) and an email address is emailed one (B177; the web sends an email the link, but this app
/// has no page to open it in): the code is typed here, then the new password, which signs the donor in on this phone.
/// The answer is the same whether or not an account matched, so the sheet never says which. If the server ever sends
/// a link instead, the sheet says so and stops.
///
/// The sheet owns [viewModel] and disposes it.
class ForgotPasswordSheet extends StatefulWidget {
  const ForgotPasswordSheet({
    super.key,
    required this.initialContact,
    required this.viewModel,
  });

  final String initialContact;
  final ForgotPasswordViewModel viewModel;

  @override
  State<ForgotPasswordSheet> createState() => _ForgotPasswordSheetState();
}

class _ForgotPasswordSheetState extends State<ForgotPasswordSheet> {
  late final TextEditingController _contact = TextEditingController(
    text: widget.initialContact,
  );
  final _code = TextEditingController();
  final _password = TextEditingController();
  final _confirmation = TextEditingController();
  bool _obscure = true;

  ForgotPasswordViewModel get _model => widget.viewModel;

  @override
  void dispose() {
    _contact.dispose();
    _code.dispose();
    _password.dispose();
    _confirmation.dispose();
    widget.viewModel.dispose();
    super.dispose();
  }

  Future<void> _submitPassword() async {
    final signedIn = await _model.submitPassword(
      _password.text,
      _confirmation.text,
    );
    // The donor is signed in on this phone: the sheet has nothing left to say.
    if (signedIn && mounted) Navigator.of(context).pop();
  }

  void _startOver() {
    _code.clear();
    _password.clear();
    _confirmation.clear();
    _model.startOver();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = M3ETheme.of(context);
    final spacing = theme.spacing;

    return Material(
      type: MaterialType.transparency,
      child: SafeArea(
        top: false,
        minimum: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SingleChildScrollView(
          primary: true,
          padding: EdgeInsetsDirectional.fromSTEB(
            spacing.xl,
            spacing.sm,
            spacing.xl,
            spacing.xxl,
          ),
          child: ListenableBuilder(
            listenable: _model,
            builder: (context, _) => Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    l10n.passwordResetTitle,
                    style: theme.typography.emphasized.headlineSmall.copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ),
                SizedBox(height: spacing.sm),
                Semantics(
                  liveRegion: true,
                  child: Text(
                    _intro(l10n),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                SizedBox(height: spacing.xl),
                ..._step(l10n, theme),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _intro(AppLocalizations l10n) => switch (_model.step) {
    ForgotPasswordStep.contact => l10n.passwordResetIntro,
    ForgotPasswordStep.code => _model.message ?? l10n.passwordResetCodeIntro,
    ForgotPasswordStep.password => l10n.passwordResetPasswordIntro,
    ForgotPasswordStep.linkSent => _model.message ?? l10n.passwordResetLinkSent,
  };

  List<Widget> _step(AppLocalizations l10n, M3EThemeData theme) {
    final busy = _model.isBusy;
    final spacing = theme.spacing;

    switch (_model.step) {
      case ForgotPasswordStep.contact:
        return [
          M3ETextField(
            // The field keeps its initial controller for the life of its state.
            key: ObjectKey(_contact),
            controller: _contact,
            enabled: !busy,
            variant: M3ETextFieldVariant.outlined,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            label: l10n.passwordResetContact,
            errorText: _model.fieldErrors['contact'] ?? _model.error,
            onChanged: (_) => _model.clearErrors(),
            onSubmitted: (_) => _model.submitContact(_contact.text),
          ),
          SizedBox(height: spacing.xl),
          _primary(
            busy ? l10n.passwordResetSending : l10n.passwordResetSend,
            busy ? null : () => _model.submitContact(_contact.text),
          ),
        ];
      case ForgotPasswordStep.code:
        return [
          M3ETextField(
            key: ObjectKey(_code),
            controller: _code,
            enabled: !busy,
            variant: M3ETextFieldVariant.outlined,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.done,
            label: l10n.passwordResetCode,
            errorText: _model.fieldErrors['code'] ?? _model.error,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9 ]')),
              LengthLimitingTextInputFormatter(7),
            ],
            onChanged: (_) => _model.clearErrors(),
            onSubmitted: (_) => _model.submitCode(_code.text),
          ),
          SizedBox(height: spacing.xl),
          _primary(
            busy ? l10n.passwordResetChecking : l10n.passwordResetVerifyCode,
            busy ? null : () => _model.submitCode(_code.text),
          ),
          SizedBox(height: spacing.sm),
          Center(
            child: M3EButton.text(
              onPressed: busy ? null : _startOver,
              child: Text(l10n.passwordResetRequestNewCode),
            ),
          ),
        ];
      case ForgotPasswordStep.password:
        final visibilityLabel = _obscure
            ? l10n.settingsShowPassword
            : l10n.settingsHidePassword;
        return [
          _passwordField(
            _password,
            l10n.settingsNewPassword,
            'password',
            TextInputAction.next,
          ),
          SizedBox(height: spacing.md),
          _passwordField(
            _confirmation,
            l10n.settingsConfirmPassword,
            'password_confirmation',
            TextInputAction.done,
            trailing: M3EIconButton(
              tooltip: visibilityLabel,
              semanticLabel: visibilityLabel,
              icon: ExcludeSemantics(
                child: Icon(
                  _obscure
                      ? Symbols.visibility_rounded
                      : Symbols.visibility_off_rounded,
                ),
              ),
              onPressed: () => setState(() => _obscure = !_obscure),
            ),
          ),
          if (_model.error case final error?) ...[
            SizedBox(height: spacing.sm),
            Semantics(
              liveRegion: true,
              child: Text(
                error,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
            ),
          ],
          SizedBox(height: spacing.xl),
          _primary(
            busy ? l10n.passwordResetSaving : l10n.passwordResetSave,
            busy ? null : _submitPassword,
          ),
        ];
      case ForgotPasswordStep.linkSent:
        return [_primary(l10n.settingsDone, () => Navigator.of(context).pop())];
    }
  }

  Widget _passwordField(
    TextEditingController controller,
    String label,
    String errorKey,
    TextInputAction action, {
    Widget? trailing,
  }) {
    return M3ETextField(
      key: ObjectKey(controller),
      controller: controller,
      enabled: !_model.isBusy,
      variant: M3ETextFieldVariant.outlined,
      obscureText: _obscure,
      keyboardType: TextInputType.visiblePassword,
      textInputAction: action,
      label: label,
      trailing: trailing,
      errorText: _model.fieldErrors[errorKey],
      onChanged: (_) => _model.clearErrors(),
      onSubmitted: action == TextInputAction.done
          ? (_) => _submitPassword()
          : null,
    );
  }

  Widget _primary(String label, VoidCallback? onPressed) {
    return M3EButton.filled(
      onPressed: onPressed,
      size: M3EButtonSize.md,
      child: Text(label),
    );
  }
}
