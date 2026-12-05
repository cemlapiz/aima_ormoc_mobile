import 'package:flutter/material.dart';
import 'package:material_3_expressive/material_3_expressive.dart';

import '../../../core/app_theme.dart';

import 'package:material_symbols_icons/symbols.dart';

/// R2.1: shown to a donor who deactivated their own donor access and has signed in. Signing in reactivates nothing;
/// this is the explicit confirmation, as on the web (the "Donor access is deactivated" page). The donor stays here
/// until they reactivate or sign out.
class ReactivationView extends StatefulWidget {
  const ReactivationView({
    super.key,
    required this.onReactivate,
    required this.onSignOut,
    this.isDarkMode = false,
  });

  /// Returns why reactivating failed, or null when it worked.
  final Future<String?> Function() onReactivate;
  final VoidCallback onSignOut;
  final bool isDarkMode;

  @override
  State<ReactivationView> createState() => _ReactivationViewState();
}

class _ReactivationViewState extends State<ReactivationView> {
  bool _isSubmitting = false;
  String? _error;

  Future<void> _reactivate() async {
    if (_isSubmitting) return;
    setState(() {
      _isSubmitting = true;
      _error = null;
    });
    final error = await widget.onReactivate();
    // On success the app replaces this screen, so only a failure needs the state back.
    if (!mounted) return;
    setState(() {
      _isSubmitting = false;
      _error = error;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDarkMode;

    return Scaffold(
      backgroundColor: AppColors.bg(isDark),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(
                    Symbols.pause_circle_rounded,
                    size: 56,
                    color: AppColors.primaryRed,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Donor access is deactivated',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.text(isDark),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Signing in does not reactivate it. Confirm below to '
                    'get your donor notifications and blood-drive matching '
                    'back, or sign out.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.4,
                      color: AppColors.textSecondary(isDark),
                    ),
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 16),
                    Text(
                      _error!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.primaryRed,
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  M3EButton(
                    onPressed: _isSubmitting ? null : _reactivate,
                    style: M3EButtonStyle.filled,
                    child: Text(
                      _isSubmitting
                          ? 'Reactivating...'
                          : 'Reactivate donor access',
                    ),
                  ),
                  const SizedBox(height: 12),
                  M3EButton(
                    onPressed: _isSubmitting ? null : widget.onSignOut,
                    style: M3EButtonStyle.outlined,
                    child: const Text('Sign out'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
