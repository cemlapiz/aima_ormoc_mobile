import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/ormoc_time.dart';
import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/notification_choices.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/app_theme.dart';
import '../view_models/notification_choices_view_model.dart';
import 'notification_break_sheet.dart';
import 'settings_page.dart';

/// R6.4: what the donor hears about, as the web's Account, Notifications page offers it: a break that pauses every
/// reminder and update for a while, and a switch for each group of notices. Security notices cannot be switched off.
class NotificationChoicesView extends StatefulWidget {
  const NotificationChoicesView({super.key, required this.repository});

  final DonorRepository repository;

  @override
  State<NotificationChoicesView> createState() =>
      _NotificationChoicesViewState();
}

class _NotificationChoicesViewState extends State<NotificationChoicesView> {
  late final NotificationChoicesViewModel _model;

  @override
  void initState() {
    super.initState();
    _model = NotificationChoicesViewModel(
      loadChoices: widget.repository.loadNotificationChoices,
      saveGroups: widget.repository.saveNotificationChoices,
      startBreak: widget.repository.startNotificationBreak,
      endBreak: widget.repository.endNotificationBreak,
    )..load();
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  void _tell(String? refusal, String done) {
    if (!mounted) return;
    SettingsPage.showFeedback(context, refusal ?? done);
  }

  Future<void> _chooseBreak() async {
    final l10n = AppLocalizations.of(context)!;
    final started = await showModalBottomSheet<bool>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      showDragHandle: true,
      constraints: const BoxConstraints(maxWidth: 720),
      builder: (_) => NotificationBreakSheet(onStart: _model.startBreakFor),
    );
    if (started == true) _tell(null, l10n.settingsBreakStarted);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final theme = M3ETheme.of(context);

    return SettingsPage(
      title: l10n.settingsNotifications,
      subtitle: l10n.settingsNotificationsSubtitle,
      body: ListenableBuilder(
        listenable: _model,
        builder: (context, _) {
          final choices = _model.choices;
          if (_model.isLoading && choices == null) {
            return const Center(child: M3ELoadingIndicator(size: 32));
          }
          if (choices == null) {
            return Center(
              child: Padding(
                padding: const EdgeInsetsDirectional.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l10n.settingsNotificationsLoadFailed,
                      textAlign: TextAlign.center,
                      style: theme.typography.baseline.bodyMedium.copyWith(
                        color: AppColors.textSecondary(isDark),
                      ),
                    ),
                    const SizedBox(height: 16),
                    M3EButton(
                      onPressed: _model.load,
                      style: M3EButtonStyle.outlined,
                      child: Text(l10n.settingsRetry),
                    ),
                  ],
                ),
              ),
            );
          }
          return ListView(
            padding: const EdgeInsetsDirectional.all(16),
            children: [
              _NotificationBreakRow(
                until: choices.breakUntil,
                onPressed: _model.isBusy
                    ? null
                    : choices.isOnBreak
                    ? () async => _tell(
                        await _model.endBreakNow(),
                        l10n.settingsBreakEnded,
                      )
                    : _chooseBreak,
              ),
              const SizedBox(height: 20),
              _groupsCard(choices, isDark),
            ],
          );
        },
      ),
    );
  }

  Widget _groupsCard(NotificationChoices choices, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    final theme = M3ETheme.of(context);
    return M3ECard(
      variant: M3ECardVariant.filled,
      color: theme.colorScheme.surface,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final group in choices.groups)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          group.label,
                          style: theme.typography.emphasized.titleSmall
                              .copyWith(color: AppColors.text(isDark)),
                        ),
                        Text(
                          group.description,
                          style: theme.typography.baseline.bodySmall.copyWith(
                            color: AppColors.textSecondary(isDark),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  M3ESwitch(
                    value: group.enabled,
                    semanticLabel: group.label,
                    onChanged: choices.isOnBreak || _model.isBusy
                        ? null
                        : (value) async => _tell(
                            await _model.setGroup(group.key, value),
                            l10n.settingsChoicesSaved,
                          ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

final class _NotificationBreakRow extends StatelessWidget {
  const _NotificationBreakRow({required this.until, required this.onPressed});

  final DateTime? until;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = M3ETheme.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final endDate = until;
    final label = endDate == null
        ? l10n.settingsPauseUpdates
        : l10n.settingsResumeUpdates;
    return M3ECard(
      variant: M3ECardVariant.filled,
      color: theme.colorScheme.surface,
      padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 12),
      child: Row(
        spacing: 12,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.typography.emphasized.titleSmall.copyWith(
                    color: AppColors.text(isDark),
                  ),
                ),
                Text(
                  endDate == null
                      ? l10n.settingsPauseDurationHint
                      : l10n.settingsBreakUntil(ormocClock(endDate)),
                  style: theme.typography.baseline.bodySmall.copyWith(
                    color: AppColors.textSecondary(isDark),
                  ),
                ),
              ],
            ),
          ),
          M3EIconButton(
            variant: M3EIconButtonVariant.filled,
            haptic: M3EHapticFeedback.light,
            semanticLabel: label,
            tooltip: label,
            onPressed: onPressed,
            icon: ExcludeSemantics(
              child: Icon(
                endDate == null
                    ? Symbols.pause_rounded
                    : Symbols.play_arrow_rounded,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
