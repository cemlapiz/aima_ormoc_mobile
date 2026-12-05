import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/network/api_errors.dart';
import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/donor_models.dart';
import '../../../../l10n/app_localizations.dart';

/// Records or withdraws a donor's willingness using the drive's API flags.
final class DriveWillingnessButton extends StatefulWidget {
  const DriveWillingnessButton({
    super.key,
    required this.drive,
    required this.repository,
    this.builder,
    this.decoration,
  });

  final BloodDrive drive;
  final DonorRepository repository;

  /// Overrides the button's colors on a surface that inverts the primary pair.
  final M3EButtonDecoration? decoration;

  /// Places a labeled button and a toolbar button for the same response.
  final Widget Function(
    BuildContext context,
    Widget button,
    Widget toolbarButton,
  )?
  builder;

  @override
  State<DriveWillingnessButton> createState() => _DriveWillingnessButtonState();
}

final class _DriveWillingnessButtonState extends State<DriveWillingnessButton> {
  bool _saving = false;

  Future<void> _save() async {
    if (_saving) return;
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final drive = widget.drive;
    setState(() => _saving = true);

    String message;
    try {
      final willing = await widget.repository.setDriveWillingness(
        drive.id,
        willing: !drive.isWilling,
      );
      message = willing
          ? l10n.driveResponseRecorded
          : l10n.driveResponseWithdrawn;
    } on ApiActionException catch (error) {
      message = error.message;
    } catch (_) {
      message = l10n.driveResponseFailed;
    } finally {
      if (mounted) setState(() => _saving = false);
    }

    if (messenger.mounted) {
      messenger.showSnackBar(SnackBar(content: Text(message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final drive = widget.drive;
    final onPressed = !_saving && (drive.isWilling || drive.canVote)
        ? _save
        : null;
    final label = _saving
        ? l10n.driveSavingResponse
        : drive.isWilling
        ? l10n.driveWithdrawResponse
        : l10n.driveWilling;
    final button = M3EButton(
      onPressed: onPressed,
      style: drive.isWilling ? M3EButtonStyle.outlined : M3EButtonStyle.filled,
      size: M3EButtonSize.sm,
      decoration: widget.decoration,
      child: Text(label, textAlign: TextAlign.center),
    );
    return widget.builder?.call(
          context,
          button,
          !_saving && !drive.isWilling
              ? button
              : M3EIconButton(
                  onPressed: onPressed,
                  tooltip: label,
                  semanticLabel: label,
                  haptic: M3EHapticFeedback.light,
                  variant: drive.isWilling
                      ? M3EIconButtonVariant.outlined
                      : M3EIconButtonVariant.filled,
                  icon: ExcludeSemantics(
                    child: Icon(
                      _saving
                          ? Symbols.hourglass_top_rounded
                          : Symbols.undo_rounded,
                    ),
                  ),
                ),
        ) ??
        button;
  }
}
