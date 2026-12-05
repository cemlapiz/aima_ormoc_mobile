import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/app_localizations.dart';

import 'package:material_symbols_icons/symbols.dart';

enum _AccountMenuAction { profile, myQr, toggleTheme, logout }

/// Opens donor account actions from the initials avatar in the home header.
final class HomeAccountMenu extends StatelessWidget {
  const HomeAccountMenu({
    super.key,
    required this.initials,
    required this.isDarkMode,
    required this.onOpenProfile,
    required this.onOpenQrCode,
    required this.onToggleTheme,
    required this.onSignOut,
  });

  final String initials;
  final bool isDarkMode;
  final VoidCallback onOpenProfile;
  final VoidCallback onOpenQrCode;
  final VoidCallback onToggleTheme;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return M3EMenu(
      position: M3EMenuAnchorPosition.bottomEnd,
      anchorBuilder: (context, open) => M3EIconButton(
        tooltip: l10n.homeAccountMenu,
        semanticLabel: l10n.homeAccountMenu,
        onPressed: open,
        size: M3EIconButtonSize.xs,
        variant: M3EIconButtonVariant.standard,
        icon: ExcludeSemantics(child: M3EListAvatar(label: initials)),
      ),
      onSelected: (value) {
        if (value is! _AccountMenuAction) return;
        switch (value) {
          case _AccountMenuAction.profile:
            onOpenProfile();
          case _AccountMenuAction.myQr:
            onOpenQrCode();
          case _AccountMenuAction.toggleTheme:
            onToggleTheme();
          case _AccountMenuAction.logout:
            onSignOut();
        }
      },
      children: [
        M3EMenuEntry(
          label: l10n.homeAccountProfile,
          leading: const ExcludeSemantics(child: Icon(Symbols.person_rounded)),
          value: _AccountMenuAction.profile,
        ),
        M3EMenuEntry(
          label: l10n.homeAccountMyQr,
          leading: const ExcludeSemantics(
            child: Icon(Symbols.qr_code_2_rounded),
          ),
          value: _AccountMenuAction.myQr,
        ),
        M3EMenuEntry(
          label: isDarkMode
              ? l10n.homeAccountLightMode
              : l10n.homeAccountDarkMode,
          leading: ExcludeSemantics(
            child: Icon(
              isDarkMode
                  ? Symbols.light_mode_rounded
                  : Symbols.dark_mode_rounded,
            ),
          ),
          value: _AccountMenuAction.toggleTheme,
        ),
        const M3EMenuDivider(),
        M3EMenuEntry(
          label: l10n.homeAccountLogout,
          leading: const ExcludeSemantics(child: Icon(Symbols.logout_rounded)),
          isDestructive: true,
          value: _AccountMenuAction.logout,
        ),
      ],
    );
  }
}
