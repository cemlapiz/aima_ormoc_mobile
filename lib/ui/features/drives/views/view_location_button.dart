import 'package:flutter/material.dart';
import 'package:material_3_expressive/material_3_expressive.dart';

import '../../../../core/platform/link_opener.dart';
import '../../../../domain/models/donor_models.dart';
import '../../../../domain/models/drive_location.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/top_alert.dart';

import 'package:material_symbols_icons/symbols.dart';

/// "View Location" (R3.6): opens the venue in the phone's maps app. Donor screens never draw a map.
class ViewLocationButton extends StatelessWidget {
  const ViewLocationButton({super.key, required this.drive}) : iconOnly = false;

  /// Opens the same map link from a toolbar action.
  const ViewLocationButton.icon({super.key, required this.drive})
    : iconOnly = true;

  final BloodDrive drive;
  final bool iconOnly;

  Future<void> _open(BuildContext context) async {
    final opened = await openExternalLink(driveLocationLink(drive.mapsQuery));
    if (!opened && context.mounted) {
      TopAlert.show(
        context,
        AppLocalizations.of(context)!.driveOpenLocationFailed,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final label = AppLocalizations.of(context)!.driveViewLocation;
    const icon = ExcludeSemantics(child: Icon(Symbols.map_rounded));
    if (iconOnly) {
      return M3EIconButton(
        onPressed: () => _open(context),
        icon: icon,
        tooltip: label,
        semanticLabel: label,
        variant: M3EIconButtonVariant.standard,
      );
    }

    return M3EButton(
      onPressed: () => _open(context),
      icon: icon,
      label: Text(label),
      style: M3EButtonStyle.text,
      size: M3EButtonSize.sm.copyWith(hPadding: 0),
    );
  }
}
