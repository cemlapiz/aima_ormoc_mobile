import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import 'core/push/push_tap_inbox.dart';
import 'data/repositories/authentication_repository.dart';
import 'data/repositories/donor_repository.dart';
import 'l10n/app_localizations.dart';
import 'ui/core/app_theme.dart';
import 'ui/features/auth/view_models/login_view_model.dart';
import 'ui/features/auth/views/login_view.dart';
import 'ui/features/auth/views/otp_view.dart';
import 'ui/features/auth/views/reactivation_view.dart';
import 'ui/features/auth/views/terms_view.dart';
import 'ui/features/home/views/donor_home_view.dart';
import 'ui/features/onboarding/views/onboarding_view.dart';
import 'ui/features/splash/views/splash_view.dart';

/// Composition root: dependencies are constructor-injected and owned here.
class AimaApp extends StatefulWidget {
  const AimaApp({
    super.key,
    required this.authenticationRepository,
    required this.demoDonorRepository,
    required this.apiDonorRepository,
    this.pushTaps,
  });

  final AuthenticationRepository authenticationRepository;
  final DonorRepository demoDonorRepository;
  final DonorRepository apiDonorRepository;

  /// Taps on a push (R6.1, B176), handed to the home screen; null where there is no push.
  final PushTapInbox? pushTaps;

  @override
  State<AimaApp> createState() => _AimaAppState();
}

class _AimaAppState extends State<AimaApp> {
  late LoginViewModel _viewModel;
  bool _isDarkMode = false;
  bool _hasCompletedSplash = false;
  bool _hasCompletedOnboarding = false;

  void _toggleTheme() {
    setState(() => _isDarkMode = !_isDarkMode);
  }

  @override
  void initState() {
    super.initState();
    _createViewModel();
  }

  void _createViewModel() {
    _viewModel = LoginViewModel(
      authenticationRepository: widget.authenticationRepository,
    );
  }

  @override
  void didUpdateWidget(covariant AimaApp oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.authenticationRepository != widget.authenticationRepository) {
      _viewModel.dispose();
      _createViewModel();
    }
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return M3EMaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      debugShowCheckedModeBanner: false,
      data: buildAppTheme(isDark: _isDarkMode),
      theme: buildMaterialTheme(),
      darkTheme: buildMaterialTheme(isDark: true),
      initialTheme: _isDarkMode ? Brightness.dark : Brightness.light,
      dynamicColoring: false,
      // M3E projects ancestor extensions without tracking theme animations.
      appBuilder: (context, child) => Theme(
        data: buildMaterialTheme(isDark: _isDarkMode),
        child: child ?? const SizedBox.shrink(),
      ),
      home: !_hasCompletedSplash
          ? SplashView(
              onFinish: () {
                setState(() => _hasCompletedSplash = true);
              },
            )
          : ListenableBuilder(
              listenable: _viewModel,
              builder: (context, _) {
                final state = _viewModel.state;
                final session = state.session;

                // 1. OTP Gate (R1.6)
                if (state.needsOtp) {
                  return OtpView(
                    reason: state.otpReason,
                    onVerify: _viewModel.verifyOtp,
                    onCancel: _viewModel.cancelOtp,
                    onCodeChanged: _viewModel.clearErrors,
                    errorMessage: state.errorMessage,
                    isSubmitting: state.isSubmitting,
                    isDarkMode: _isDarkMode,
                  );
                }

                // 2. Reactivation Gate (R2.1): before the Terms, as on the web.
                if (session != null && session.isDeactivated) {
                  return ReactivationView(
                    onReactivate: _viewModel.reactivate,
                    onSignOut: _viewModel.signOut,
                    isDarkMode: _isDarkMode,
                  );
                }

                // 3. Terms Gate (R1.15)
                if (session != null && !session.termsAccepted) {
                  return TermsView(
                    loadTerms: _viewModel.loadTerms,
                    onAccept: _viewModel.acceptTerms,
                    onSignOut: _viewModel.signOut,
                    isDarkMode: _isDarkMode,
                  );
                }

                // 4. Home / Auth flow
                if (session != null) {
                  return DonorHomeView(
                    session: session,
                    repository: widget.authenticationRepository.isApiSession
                        ? widget.apiDonorRepository
                        : widget.demoDonorRepository,
                    onSignOut: _viewModel.signOut,
                    onDeactivate: _viewModel.deactivate,
                    onStopUsingData: _viewModel.stopUsingMyData,
                    isDarkMode: _isDarkMode,
                    onToggleTheme: _toggleTheme,
                    pushTaps: widget.pushTaps,
                  );
                }
                if (!_hasCompletedOnboarding) {
                  return OnboardingView(
                    isDarkMode: _isDarkMode,
                    onFinish: () {
                      setState(() => _hasCompletedOnboarding = true);
                    },
                  );
                }
                return LoginView(viewModel: _viewModel);
              },
            ),
    );
  }
}
