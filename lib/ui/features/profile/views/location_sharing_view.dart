import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/background/location_refresh_scheduler.dart';
import '../../../../core/platform/device_position.dart';
import '../../../../data/repositories/donor_repository.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/app_theme.dart';
import '../view_models/location_sharing_view_model.dart';
import 'settings_page.dart';
import 'terms_reading_view.dart';

/// The offline demo never reads a real position; it reports a fixed place in Ormoc.
class _DemoPositionProvider implements PositionProvider {
  const _DemoPositionProvider();

  @override
  Future<DevicePosition> current() async =>
      (latitude: 11.004237, longitude: 124.61129);

  @override
  Future<bool> isAllowed() async => true;

  @override
  Future<void> openSettings() async {}

  @override
  Future<bool> hasBackgroundAccess() async => true;

  @override
  Future<void> requestBackgroundAccess() async {}
}

/// R2.4, R2.8: live location sharing as a plain toggle (owner, 2026-11-07). Turning it on asks the phone for its
/// location once; the server keeps only the nearest barangay, never the position. The screen says nothing about where
/// the donor is, when it was shared or whether it is already sharing; turning it off deletes what was kept.
/// The Terms' heading for Part B, the Data Privacy Notice: the id the web page gives it.
const _privacyNoticeAnchor = 'part-b--data-privacy-notice';

class LocationSharingView extends StatefulWidget {
  const LocationSharingView({
    super.key,
    required this.repository,
    this.positions,
  });

  final DonorRepository repository;

  /// Where positions come from; the phone's location unless a test or the demo says otherwise.
  final PositionProvider? positions;

  @override
  State<LocationSharingView> createState() => _LocationSharingViewState();
}

class _LocationSharingViewState extends State<LocationSharingView>
    with WidgetsBindingObserver {
  late final LocationSharingViewModel _model;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _model = LocationSharingViewModel(
      loadSharing: widget.repository.loadLocationSharing,
      setConsent: widget.repository.setLocationSharing,
      report: widget.repository.reportLocation,
      positions:
          widget.positions ??
          (widget.repository.isLive
              ? const DevicePositionProvider()
              : const _DemoPositionProvider()),
      scheduler: widget.repository.isLive
          ? const WorkmanagerLocationRefreshScheduler()
          : const NoLocationRefreshScheduler(),
    )..load();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _model.dispose();
    super.dispose();
  }

  /// The donor may have just allowed location in the phone's settings.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _model.refreshPermission();
  }

  void _tell(SharingResult? result) {
    if (result == null || !mounted) return;
    SettingsPage.showFeedback(context, result.message);
  }

  Future<bool> _confirm({
    required String title,
    required String body,
    required String action,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final theme = M3ETheme.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: theme.colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        scrollable: true,
        title: Text(
          title,
          style: theme.typography.emphasized.titleLarge.copyWith(
            color: AppColors.text(isDark),
          ),
        ),
        content: Text(
          body,
          style: theme.typography.baseline.bodyMedium.copyWith(
            height: 1.4,
            color: AppColors.textSecondary(isDark),
          ),
        ),
        actions: [
          M3EButton(
            onPressed: () => Navigator.of(context).pop(false),
            style: M3EButtonStyle.text,
            child: Text(l10n.settingsCancel),
          ),
          M3EButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: M3EButtonStyle.filled,
            child: Text(action),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }

  /// Shown once after sharing is turned on without access in the background: the first location is kept, but it will
  /// not be refreshed until the donor allows it.
  Future<void> _explainBackground() async {
    if (!mounted || !_model.shouldExplainBackground) return;
    final l10n = AppLocalizations.of(context)!;
    final agreed = await _confirm(
      title: l10n.settingsLocationBackgroundTitle,
      body: l10n.settingsLocationBackgroundDescription,
      action: l10n.settingsContinue,
    );
    if (!mounted) return;
    if (agreed) {
      await _model.allowBackground();
    } else {
      _model.dismissBackgroundExplanation();
    }
  }

  Future<void> _toggle(bool turnOn) async {
    final l10n = AppLocalizations.of(context)!;
    if (turnOn) {
      final agreed = await _confirm(
        title: l10n.settingsLocationEnableTitle,
        body: l10n.settingsLocationEnableDescription,
        action: l10n.settingsLocationEnable,
      );
      if (!agreed || !mounted) return;
      _tell(await _model.turnOn());
      await _explainBackground();
    } else {
      final agreed = await _confirm(
        title: l10n.settingsLocationDisableTitle,
        body: l10n.settingsLocationDisableDescription,
        action: l10n.settingsLocationDisable,
      );
      if (!agreed || !mounted) return;
      _tell(await _model.turnOff());
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final theme = M3ETheme.of(context);

    return SettingsPage(
      title: l10n.settingsLocationSharing,
      subtitle: l10n.settingsLocationDescription,
      actions: [
        M3EIconButton(
          variant: M3EIconButtonVariant.standard,
          tooltip: l10n.settingsPrivacyNotice,
          semanticLabel: l10n.settingsPrivacyNotice,
          icon: const ExcludeSemantics(child: Icon(Symbols.shield_rounded)),
          onPressed: _openPrivacyNotice,
        ),
      ],
      body: ListenableBuilder(
        listenable: _model,
        builder: (context, _) {
          if (_model.isLoading && _model.consented == null) {
            return const Center(child: M3ELoadingIndicator(size: 32));
          }
          final consented = _model.consented;
          if (_model.failed || consented == null) {
            return Center(
              child: Padding(
                padding: const EdgeInsetsDirectional.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l10n.settingsLocationLoadFailed,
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
          return _content(consented, isDark);
        },
      ),
    );
  }

  /// D26: the web's Privacy notice link, opening the Terms at the Data Privacy Notice.
  void _openPrivacyNotice() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TermsReadingView(
          repository: widget.repository,
          initialAnchor: _privacyNoticeAnchor,
        ),
      ),
    );
  }

  Widget _content(bool consented, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    final theme = M3ETheme.of(context);
    return ListView(
      padding: const EdgeInsetsDirectional.all(16),
      children: [
        M3ECard(
          variant: M3ECardVariant.filled,
          color: theme.colorScheme.surface,
          padding: EdgeInsets.zero,
          child: Material(
            type: MaterialType.transparency,
            child: ListTile(
              title: Text(l10n.settingsLocationSharing),
              subtitle: Text(l10n.settingsLocationDetail),
              trailing: M3ESwitch(
                value: consented,
                semanticLabel: l10n.settingsLocationSharing,
                onChanged: _model.isBusy ? null : _toggle,
              ),
            ),
          ),
        ),
        // Only when sharing is on and the phone no longer lets the app read its location.
        if (_model.needsPermission) ...[
          const SizedBox(height: 16),
          M3ECard(
            variant: M3ECardVariant.filled,
            color: theme.colorScheme.surface,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const ExcludeSemantics(
                  child: Icon(
                    Symbols.location_off_rounded,
                    color: AppColors.primaryRed,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.settingsLocationPermissionNeeded,
                    style: theme.typography.baseline.bodyMedium.copyWith(
                      color: AppColors.text(isDark),
                    ),
                  ),
                ),
                M3EButton(
                  onPressed: _model.openSettings,
                  style: M3EButtonStyle.text,
                  child: Text(l10n.settingsOpenPhoneSettings),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
