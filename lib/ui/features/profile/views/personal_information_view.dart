import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/personal_information.dart';
import '../../../core/app_theme.dart';
import 'settings_page.dart';

/// R4.3: the details recorded about the donor, as the web's Account page shows them: read-only. A correction is made by
/// blood-bank staff or the DPO, so the screen says that in words (the app cannot open the Terms' link, B108).
class PersonalInformationView extends StatefulWidget {
  const PersonalInformationView({super.key, required this.repository});

  final DonorRepository repository;

  @override
  State<PersonalInformationView> createState() =>
      _PersonalInformationViewState();
}

class _PersonalInformationViewState extends State<PersonalInformationView> {
  late Future<PersonalInformation> _information;

  @override
  void initState() {
    super.initState();
    _information = widget.repository.loadPersonalInformation();
  }

  void _reload() {
    setState(() => _information = widget.repository.loadPersonalInformation());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final theme = M3ETheme.of(context);

    return SettingsPage(
      title: l10n.settingsPersonalInformation,
      subtitle: l10n.settingsPersonalInformationSubtitle,
      body: FutureBuilder<PersonalInformation>(
        future: _information,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: M3ELoadingIndicator(size: 32));
          }
          final information = snapshot.data;
          if (snapshot.hasError || information == null) {
            return Center(
              child: Padding(
                padding: const EdgeInsetsDirectional.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l10n.settingsPersonalInformationLoadFailed,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary(isDark),
                      ),
                    ),
                    const SizedBox(height: 16),
                    M3EButton(
                      onPressed: _reload,
                      style: M3EButtonStyle.outlined,
                      child: Text(l10n.settingsRetry),
                    ),
                  ],
                ),
              ),
            );
          }
          final birthdate = information.birthdate;
          return ListView(
            padding: const EdgeInsetsDirectional.all(16),
            children: [
              M3ECard(
                variant: M3ECardVariant.filled,
                color: theme.colorScheme.surface,
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _field(l10n.settingsFullName, information.fullName, isDark),
                    _field(
                      l10n.settingsBirthdate,
                      birthdate == null
                          ? l10n.settingsNotRecorded
                          : l10n.settingsBirthdateValue(birthdate),
                      isDark,
                    ),
                    _field(
                      l10n.settingsSex,
                      _sexLabel(l10n, information.sex) ??
                          l10n.settingsNotRecorded,
                      isDark,
                    ),
                    _field(
                      l10n.settingsAddress,
                      information.address ?? l10n.settingsNotRecorded,
                      isDark,
                      last: true,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _CorrectionNoticeCard(
                message: l10n.settingsPersonalInformationCorrections,
              ),
            ],
          );
        },
      ),
    );
  }

  String? _sexLabel(AppLocalizations l10n, String? sex) => switch (sex) {
    'MALE' => l10n.settingsMale,
    'FEMALE' => l10n.settingsFemale,
    _ => sex,
  };

  Widget _field(String label, String value, bool isDark, {bool last = false}) {
    final theme = M3ETheme.of(context);
    return Padding(
      padding: EdgeInsetsDirectional.only(bottom: last ? 0 : 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary(isDark),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: theme.typography.emphasized.bodyLarge.copyWith(
              color: AppColors.text(isDark),
            ),
          ),
        ],
      ),
    );
  }
}

final class _CorrectionNoticeCard extends StatelessWidget {
  const _CorrectionNoticeCard({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final colors = theme.colorScheme;
    return M3ECard(
      variant: M3ECardVariant.filled,
      color: colors.surfaceContainerLow,
      padding: const EdgeInsetsDirectional.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          ExcludeSemantics(
            child: Icon(Symbols.info_rounded, color: colors.onSurfaceVariant),
          ),
          Expanded(
            child: Text(
              message,
              style: theme.typography.baseline.bodyMedium.copyWith(
                color: colors.onSurfaceVariant,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
