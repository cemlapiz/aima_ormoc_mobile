import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/network/api_errors.dart';
import '../../../../core/ormoc_time.dart';
import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/donor_models.dart';
import '../../../../l10n/app_localizations.dart';
import 'settings_page.dart';

/// R1.13: lists trusted devices and lets the donor revoke another device.
final class TrustedDevicesPage extends StatefulWidget {
  const TrustedDevicesPage({super.key, required this.repository});

  final DonorRepository repository;

  @override
  State<TrustedDevicesPage> createState() => _TrustedDevicesPageState();
}

class _TrustedDevicesPageState extends State<TrustedDevicesPage> {
  bool _revoking = false;

  Future<void> _revoke(TrustedDeviceRecord device) async {
    if (_revoking) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() => _revoking = true);
    try {
      await widget.repository.revokeTrustedDevice(device.id);
      if (mounted) {
        SettingsPage.showFeedback(
          context,
          l10n.settingsDeviceRevoked(device.label),
        );
      }
    } on ApiActionException catch (error) {
      if (mounted) SettingsPage.showFeedback(context, error.message);
    } finally {
      if (mounted) setState(() => _revoking = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = M3ETheme.of(context);
    return SettingsPage(
      title: l10n.settingsTrustedDevices,
      subtitle: l10n.settingsDevicesDescription,
      body: ListenableBuilder(
        listenable: widget.repository,
        builder: (context, _) {
          final devices = widget.repository.getTrustedDevices();
          return ListView(
            padding: const EdgeInsetsDirectional.all(16),
            children: [
              if (devices.isEmpty)
                Text(l10n.settingsNoTrustedDevices)
              else
                M3ECard(
                  variant: M3ECardVariant.filled,
                  color: theme.colorScheme.surface,
                  padding: EdgeInsets.zero,
                  child: Material(
                    type: MaterialType.transparency,
                    child: Column(
                      children: [
                        for (final device in devices)
                          _TrustedDeviceItem(
                            key: ValueKey(device.id),
                            device: device,
                            onRevoke: _revoking ? null : () => _revoke(device),
                          ),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

final class _TrustedDeviceItem extends StatelessWidget {
  const _TrustedDeviceItem({
    super.key,
    required this.device,
    required this.onRevoke,
  });

  final TrustedDeviceRecord device;
  final VoidCallback? onRevoke;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = M3ETheme.of(context);
    final lastUsed = device.lastUsed;
    return ListTile(
      leading: ExcludeSemantics(
        child: Icon(
          device.platform == 'Android'
              ? Symbols.phone_android_rounded
              : Symbols.devices_rounded,
          color: theme.colorScheme.primary,
        ),
      ),
      title: Text(device.label),
      subtitle: Text(
        device.isCurrentDevice
            ? l10n.settingsCurrentDevice
            : lastUsed == null
            ? l10n.settingsDeviceLastUsedUnknown
            : l10n.settingsDeviceLastUsed(ormocClock(lastUsed)),
      ),
      trailing: device.isCurrentDevice
          ? null
          : M3EIconButton(
              variant: M3EIconButtonVariant.standard,
              semanticLabel: l10n.settingsRevokeDevice(device.label),
              icon: const ExcludeSemantics(
                child: Icon(Symbols.link_off_rounded),
              ),
              onPressed: onRevoke,
            ),
    );
  }
}
