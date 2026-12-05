import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/app_localizations.dart';
import '../view_models/login_view_model.dart';
import 'forgot_password_sheet.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key, required this.viewModel});

  final LoginViewModel viewModel;

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    widget.viewModel.signIn(
      email: _emailController.text,
      password: _passwordController.text,
    );
  }

  void _fillDemoAccount() {
    final credentials = widget.viewModel.demoCredentials;
    if (credentials == null) return;
    _emailController.text = credentials.email;
    _passwordController.text = credentials.password;
    widget.viewModel.clearErrors();
  }

  void _showForgotPassword() {
    M3EBottomSheet.show<void>(
      context,
      showDragHandle: true,
      initialValue: M3EBottomSheetValue.expanded,
      builder: (context) => ForgotPasswordSheet(
        initialContact: _emailController.text.trim(),
        viewModel: widget.viewModel.forgotPassword(),
      ),
    );
  }

  void _showAccountHelp() {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final textTheme = theme.textTheme;
    M3EBottomSheet.show<void>(
      context,
      showDragHandle: true,
      initialValue: M3EBottomSheetValue.expanded,
      builder: (context) => Material(
        color: Colors.transparent,
        child: M3ECard(
          color: colors.surface,
          child: SafeArea(
            top: false,
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colors.primaryContainer,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Symbols.help_rounded,
                      color: colors.onPrimaryContainer,
                      size: 28,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Donor Registration',
                    style: textTheme.titleLarge?.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Donor accounts are issued by authorized Blood Service Facilities in Ormoc City. '
                    'During your next walk-in donation visit, ask the facility staff to activate your donor credentials.',
                    textAlign: TextAlign.center,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 24),
                  M3EButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: M3EButtonStyle.filled,
                    child: const Text('Understood'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.viewModel.state;
    final canSubmit = !state.isSubmitting;
    final credentials = widget.viewModel.demoCredentials;
    final l10n = AppLocalizations.of(context)!;
    final theme = M3ETheme.of(context);
    final colors = theme.colorScheme;
    final textTheme = theme.textTheme;
    final spacing = theme.spacing;
    final padding = EdgeInsetsDirectional.symmetric(
      horizontal: spacing.xl,
      vertical: spacing.xxl,
    );

    return Scaffold(
      backgroundColor: colors.surface,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: padding,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: (constraints.maxHeight - padding.vertical).clamp(
                  0,
                  double.infinity,
                ),
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 380),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        l10n.appTitle,
                        style: theme.typography.emphasized.titleSmall.copyWith(
                          color: colors.primary,
                        ),
                      ),
                      SizedBox(height: spacing.sm),
                      Semantics(
                        header: true,
                        child: Text(
                          l10n.loginSignIn,
                          style: theme.typography.emphasized.headlineLarge
                              .copyWith(color: colors.onSurface),
                        ),
                      ),
                      SizedBox(height: spacing.xxl),
                      M3ETextField(
                        controller: _emailController,
                        enabled: canSubmit,
                        variant: M3ETextFieldVariant.outlined,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        label: l10n.loginEmail,
                        errorText: state.emailError,
                        onChanged: (_) => widget.viewModel.clearErrors(),
                      ),
                      SizedBox(height: spacing.lg),
                      M3ETextField(
                        controller: _passwordController,
                        enabled: canSubmit,
                        variant: M3ETextFieldVariant.outlined,
                        obscureText: true,
                        showPasswordToggle: true,
                        showPasswordSemanticsLabel: l10n.loginShowPassword,
                        hidePasswordSemanticsLabel: l10n.loginHidePassword,
                        keyboardType: TextInputType.visiblePassword,
                        textInputAction: TextInputAction.done,
                        label: l10n.loginPassword,
                        errorText: state.passwordError,
                        onSubmitted: (_) => _submit(),
                        onChanged: (_) => widget.viewModel.clearErrors(),
                      ),
                      Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: M3EButton.text(
                          onPressed: canSubmit ? _showForgotPassword : null,
                          child: Text(l10n.loginForgotPassword),
                        ),
                      ),
                      SizedBox(height: spacing.sm),
                      if (state.errorMessage != null) ...[
                        Semantics(
                          liveRegion: true,
                          child: Text(
                            state.errorMessage!,
                            style: textTheme.bodyMedium?.copyWith(
                              color: colors.error,
                            ),
                          ),
                        ),
                        SizedBox(height: spacing.md),
                      ],
                      M3EButton.filled(
                        onPressed: canSubmit ? _submit : null,
                        size: M3EButtonSize.md,
                        child: canSubmit
                            ? Text(l10n.loginSignIn)
                            : M3ELoadingIndicator(
                                size: spacing.xl,
                                semanticLabel: l10n.loginSigningIn,
                              ),
                      ),
                      SizedBox(height: spacing.md),
                      Center(
                        child: M3EButton.text(
                          onPressed: canSubmit ? _showAccountHelp : null,
                          child: Text(l10n.loginAccountHelp),
                        ),
                      ),
                      if (credentials != null) ...[
                        SizedBox(height: spacing.xl),
                        M3ECard(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Symbols.science_rounded,
                                    size: 16,
                                    color: colors.onSurfaceVariant,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      'Demo Testing Account',
                                      style: textTheme.titleSmall?.copyWith(
                                        color: colors.onSurface,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              M3EButton(
                                onPressed: canSubmit ? _fillDemoAccount : null,
                                label: const Text(
                                  'Auto-Fill Demo (Alex Donor)',
                                ),
                                icon: const Icon(Symbols.bolt_rounded),
                                style: M3EButtonStyle.outlined,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
