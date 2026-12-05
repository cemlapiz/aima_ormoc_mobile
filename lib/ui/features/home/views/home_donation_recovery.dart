import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../core/app_theme.dart';

/// Shows the time until the next eligible date after a donation.
class HomeDonationRecovery extends StatelessWidget {
  const HomeDonationRecovery({
    super.key,
    required this.firstName,
    required this.daysLeft,
    required this.progress,
    required this.eligibleDate,
    required this.lastDonation,
  });

  final String firstName;
  final int daysLeft;
  final double? progress;
  final DateTime eligibleDate;
  final DateTime? lastDonation;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = M3ETheme.of(context);
    final colors = HomeHeaderColors.of(context);
    final supportingStyle = theme.textTheme.bodyMedium?.copyWith(
      color: colors.supportingText,
    );
    final countdown = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          l10n.homeRecoveryDayCount(daysLeft),
          style: theme.textTheme.displayMedium?.copyWith(
            color: colors.lightForeground,
          ),
        ),
        Text(
          l10n.homeRecoveryTimeLeft(daysLeft),
          textAlign: TextAlign.center,
          style: supportingStyle,
        ),
      ],
    );

    return Column(
      children: [
        MergeSemantics(
          child: switch (progress) {
            final value? => _RecoveryRing(value: value, child: countdown),
            null => countdown,
          },
        ),
        const SizedBox(height: 16),
        Semantics(
          header: true,
          child: Text(
            firstName.isEmpty
                ? l10n.homeRecoveryTitle
                : l10n.homeRecoveryTitleWithName(firstName),
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: colors.lightForeground,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.homeRecoveryEligibleAgain(eligibleDate),
          textAlign: TextAlign.center,
          style: supportingStyle,
        ),
        if (lastDonation case final date?) ...[
          const SizedBox(height: 4),
          Text(
            l10n.homeRecoveryLastDonation(date),
            textAlign: TextAlign.center,
            style: supportingStyle,
          ),
        ],
      ],
    );
  }
}

class _RecoveryRing extends StatefulWidget {
  const _RecoveryRing({required this.value, required this.child});

  final double value;
  final Widget child;

  @override
  State<_RecoveryRing> createState() => _RecoveryRingState();
}

class _RecoveryRingState extends State<_RecoveryRing> {
  bool _animationEnabled = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = M3ETheme.of(context);
    final colors = HomeHeaderColors.of(context);
    final allowsMotion = !MediaQuery.disableAnimationsOf(context);
    final animate = _animationEnabled && allowsMotion;

    return Semantics(
      button: true,
      enabled: allowsMotion,
      toggled: animate,
      label: l10n.homeRecoveryWaveAnimation,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: allowsMotion
              ? () => setState(() => _animationEnabled = !_animationEnabled)
              : null,
          child: Stack(
            alignment: Alignment.center,
            children: [
              ExcludeSemantics(
                child: SizedBox.square(
                  dimension: 184,
                  child: FittedBox(
                    child: TickerMode(
                      enabled:
                          animate && ModalRoute.isCurrentOf(context) != false,
                      child: M3EProgressIndicator.circularWavy(
                        value: widget.value,
                        size: 56,
                        strokeWidth: 4,
                        trackStrokeWidth: 4,
                        wavelength: 12,
                        amplitude: 1,
                        gapSize: 2,
                        color: theme.colorScheme.tertiaryContainer,
                        trackColor: colors.bannerBackground,
                      ),
                    ),
                  ),
                ),
              ),
              widget.child,
            ],
          ),
        ),
      ),
    );
  }
}
