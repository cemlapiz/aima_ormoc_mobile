import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/donor_session.dart';
import '../../../../domain/models/eligibility_display.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../l10n/eligibility_status_label.dart';
import '../../eligibility/views/eligibility_view.dart';
import '../../home/view_models/account_verification_notifier.dart';
import 'help_view.dart';
import 'history_view.dart';
import 'settings_view.dart';
import 'terms_reading_view.dart';

/// R4.3, R8.1: the donor's identity, donation figures, and the three entries
/// into their record. The Donor QR lives in the app bar; history and the
/// account controls get their own pages.
class ProfileView extends StatefulWidget {
  const ProfileView({
    super.key,
    required this.session,
    required this.repository,
    required this.onSignOut,
    required this.onToggleTheme,
    required this.onDeactivate,
    required this.onStopUsingData,
    this.onNavigateTab,
    this.isDarkMode = false,
    this.scrollController,
  });

  final DonorSession session;
  final DonorRepository repository;
  final VoidCallback onSignOut;
  final VoidCallback onToggleTheme;
  final Future<String?> Function(String password) onDeactivate;
  final Future<String?> Function(String password) onStopUsingData;
  final ValueChanged<int>? onNavigateTab;
  final bool isDarkMode;
  final ScrollController? scrollController;

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  void _openHistory() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => HistoryView(
          repository: widget.repository,
          isDarkMode: widget.isDarkMode,
        ),
      ),
    );
  }

  void _openEligibility() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => EligibilityView(
          repository: widget.repository,
          session: widget.session,
          onNavigateTab: widget.onNavigateTab,
          isDarkMode: widget.isDarkMode,
        ),
      ),
    );
  }

  void _openSettings() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SettingsView(
          repository: widget.repository,
          onToggleTheme: widget.onToggleTheme,
          onDeactivate: widget.onDeactivate,
          onStopUsingData: widget.onStopUsingData,
        ),
      ),
    );
  }

  void _openHelp() => Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => HelpView(
        repository: widget.repository,
        isDarkMode: widget.isDarkMode,
      ),
    ),
  );

  void _openTerms() => Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => TermsReadingView(repository: widget.repository),
    ),
  );

  String _eligibilityLabel(AppLocalizations l10n) {
    final session = widget.session;
    var status = session.eligibilityStatus;
    final date = session.nextEligibleDate;
    if (status == null && date != null) {
      status = donationCalendarDaysBetween(DateTime.now(), date) > 0
          ? 'waiting'
          : 'eligible';
    }
    return eligibilityStatusLabel(l10n, status) ??
        l10n.profileEligibilityUnknown;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = M3ETheme.of(context);
    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceContainerLowest,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: ListView(
              controller: widget.scrollController,
              padding: const EdgeInsetsDirectional.all(16),
              children: [
                _IdentityCard(
                  session: widget.session,
                  repository: widget.repository,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _StatCard(
                        icon: Symbols.bloodtype_rounded,
                        label: l10n.profileTotalDonations,
                        value: '${widget.session.totalDonations}',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _StatCard(
                        icon: Symbols.favorite_rounded,
                        label: l10n.profileEligibility,
                        value: _eligibilityLabel(l10n),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                M3EList(
                  variant: M3ECardVariant.filled,
                  color: theme.colorScheme.surface,
                  itemCount: 5,
                  itemBuilder: (context, index) => M3EListItem(
                    leading: Icon(switch (index) {
                      0 => Symbols.history_rounded,
                      1 => Symbols.favorite_rounded,
                      2 => Symbols.tune_rounded,
                      3 => Symbols.help_rounded,
                      _ => Symbols.policy_rounded,
                    }, color: theme.colorScheme.primary),
                    headline: switch (index) {
                      0 => l10n.profileDonationHistory,
                      1 => l10n.profileEligibility,
                      2 => l10n.profileSettings,
                      3 => l10n.settingsHelp,
                      _ => l10n.settingsTerms,
                    },
                    trailing: Icon(
                      Symbols.chevron_right_rounded,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  onTap: (index) => switch (index) {
                    0 => _openHistory(),
                    1 => _openEligibility(),
                    2 => _openSettings(),
                    3 => _openHelp(),
                    _ => _openTerms(),
                  },
                ),
                const SizedBox(height: 24),
                M3EButton.outlined(
                  onPressed: widget.onSignOut,
                  child: Text(l10n.profileSignOut),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

final class _IdentityCard extends StatelessWidget {
  const _IdentityCard({required this.session, required this.repository});

  final DonorSession session;
  final DonorRepository repository;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    return Row(
      children: [
        CircleAvatar(
          radius: 32,
          backgroundColor: theme.colorScheme.primary,
          child: Text(
            session.bloodType,
            style: theme.typography.emphasized.titleLarge.copyWith(
              color: theme.colorScheme.onPrimary,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(
                      session.displayName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.typography.emphasized.titleLarge,
                    ),
                  ),
                  const SizedBox(width: 4),
                  _VerifiedBadge(
                    repository: repository,
                    donorId: session.donorId,
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                session.donorId,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                session.email,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Mirrors the Home header's verification check: one verified contact shows
/// the badge beside the donor's name.
final class _VerifiedBadge extends ConsumerWidget {
  const _VerifiedBadge({required this.repository, required this.donorId});

  final DonorRepository repository;
  final String donorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(
      accountVerificationProvider((repository, donorId)),
    );
    final verified = status.maybeWhen(
      data: (value) => value == AccountVerification.verified,
      orElse: () => false,
    );
    if (!verified) return const SizedBox.shrink();
    final colors = M3ETheme.of(context).colorScheme;
    return Icon(
      Symbols.verified_rounded,
      size: 18,
      fill: 1,
      semanticLabel: AppLocalizations.of(context)!.homeAccountVerified,
      color: colors.tertiary,
    );
  }
}

final class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    return M3ECard(
      variant: M3ECardVariant.filled,
      color: theme.colorScheme.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: theme.colorScheme.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(value, style: theme.typography.emphasized.titleLarge),
        ],
      ),
    );
  }
}
