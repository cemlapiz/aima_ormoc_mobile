import 'dart:async';

import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/donor_repository.dart';
import '../../../../l10n/app_localizations.dart';
import 'change_password_page.dart';
import 'contacts_view.dart';
import 'location_sharing_view.dart';
import 'notification_choices_view.dart';
import 'password_confirmation_page.dart';
import 'personal_information_view.dart';
import 'settings_page.dart';
import 'trusted_devices_page.dart';

/// Groups donor account, privacy, and appearance settings by subject.
final class SettingsView extends StatelessWidget {
  const SettingsView({
    super.key,
    required this.repository,
    required this.onToggleTheme,
    required this.onDeactivate,
    required this.onStopUsingData,
  });

  final DonorRepository repository;
  final VoidCallback onToggleTheme;
  final Future<String?> Function(String password) onDeactivate;
  final Future<String?> Function(String password) onStopUsingData;

  void _push(BuildContext context, Widget page) => unawaited(
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page)),
  );

  void _openDeactivation(BuildContext context, AppLocalizations l10n) => _push(
    context,
    PasswordConfirmationPage(
      title: l10n.settingsDeactivateTitle,
      subtitle: l10n.settingsDeactivateSubtitle,
      consequences: [
        l10n.settingsDeactivateMatching,
        l10n.settingsDeactivateRecords,
        l10n.settingsDeactivateOtherAccess,
        l10n.settingsDeactivateDonate,
        l10n.settingsDeactivateReturn,
      ],
      cancelLabel: l10n.settingsKeepAccess,
      confirmLabel: l10n.settingsDeactivateConfirm,
      busyLabel: l10n.settingsDeactivating,
      onConfirm: onDeactivate,
      isLive: repository.isLive,
    ),
  );

  void _openStopUsingData(BuildContext context, AppLocalizations l10n) => _push(
    context,
    PasswordConfirmationPage(
      title: l10n.settingsStopDataTitle,
      subtitle: l10n.settingsStopDataSubtitle,
      consequences: [
        l10n.settingsStopDataAccess,
        l10n.settingsStopDataDonation,
        l10n.settingsStopDataRecords,
        l10n.settingsStopDataReturn,
      ],
      cancelLabel: l10n.settingsCancel,
      confirmLabel: l10n.settingsStopData,
      busyLabel: l10n.settingsWorking,
      onConfirm: onStopUsingData,
      isLive: repository.isLive,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SettingsPage(
      title: l10n.settingsTitle,
      subtitle: l10n.settingsSubtitle,
      body: SingleChildScrollView(
        padding: const EdgeInsetsDirectional.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _SettingsSection(
              title: l10n.settingsYourAccount,
              items: [
                _SettingsEntry(
                  icon: Symbols.person_rounded,
                  label: l10n.settingsPersonalInformation,
                  onTap: () => _push(
                    context,
                    PersonalInformationView(repository: repository),
                  ),
                ),
                _SettingsEntry(
                  icon: Symbols.password_rounded,
                  label: l10n.settingsChangePassword,
                  onTap: () => _push(
                    context,
                    ChangePasswordPage(onChange: repository.changePassword),
                  ),
                ),
              ],
            ),
            _SettingsSection(
              title: l10n.settingsPrivacy,
              items: [
                _SettingsEntry(
                  icon: Symbols.notifications_rounded,
                  label: l10n.settingsNotifications,
                  onTap: () => _push(
                    context,
                    NotificationChoicesView(repository: repository),
                  ),
                ),
                _SettingsEntry(
                  icon: Symbols.location_on_rounded,
                  label: l10n.settingsLocationSharing,
                  onTap: () => _push(
                    context,
                    LocationSharingView(repository: repository),
                  ),
                ),
                _SettingsEntry(
                  icon: Symbols.contacts_rounded,
                  label: l10n.settingsContacts,
                  onTap: () =>
                      _push(context, ContactsView(repository: repository)),
                ),
                _SettingsEntry(
                  icon: Symbols.devices_rounded,
                  label: l10n.settingsTrustedDevices,
                  onTap: () => _push(
                    context,
                    TrustedDevicesPage(repository: repository),
                  ),
                ),
              ],
            ),
            _SettingsSection(
              title: l10n.settingsAppearance,
              items: [
                _SettingsEntry(
                  icon: Symbols.dark_mode_rounded,
                  label: l10n.settingsDarkMode,
                  trailing: M3ESwitch(
                    value: Theme.of(context).brightness == Brightness.dark,
                    semanticLabel: l10n.settingsDarkMode,
                    onChanged: (_) => onToggleTheme(),
                  ),
                ),
              ],
            ),
            _SettingsSection(
              title: l10n.settingsAccountActions,
              items: [
                _SettingsEntry(
                  icon: Symbols.pause_circle_rounded,
                  label: l10n.settingsDeactivate,
                  onTap: () => _openDeactivation(context, l10n),
                ),
                _SettingsEntry(
                  icon: Symbols.no_accounts_rounded,
                  label: l10n.settingsStopData,
                  onTap: () => _openStopUsingData(context, l10n),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// One setting row. [onTap] is null for rows with their own control, so the
/// list leaves their taps alone.
final class _SettingsEntry {
  const _SettingsEntry({
    required this.icon,
    required this.label,
    this.onTap,
    this.trailing,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final Widget? trailing;
}

final class _SettingsSection extends StatelessWidget {
  const _SettingsSection({required this.title, required this.items});

  final String title;
  final List<_SettingsEntry> items;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
            child: Text(
              title,
              style: theme.typography.emphasized.titleSmall.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
          ),
          M3ECard(
            variant: M3ECardVariant.filled,
            color: theme.colorScheme.surface,
            padding: EdgeInsets.zero,
            clipBehavior: Clip.antiAlias,
            child: Material(
              type: MaterialType.transparency,
              child: Column(
                children: [
                  for (final entry in items)
                    ListTile(
                      leading: ExcludeSemantics(
                        child: Icon(
                          entry.icon,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      onTap: entry.onTap,
                      title: Text(entry.label),
                      trailing:
                          entry.trailing ??
                          ExcludeSemantics(
                            child: Icon(
                              Directionality.of(context) == TextDirection.rtl
                                  ? Symbols.chevron_left_rounded
                                  : Symbols.chevron_right_rounded,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
