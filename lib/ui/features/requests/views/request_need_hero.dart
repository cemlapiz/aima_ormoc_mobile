import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../theme/request_detail_theme.dart';
import '../../../core/facility_logo.dart';

/// Shows the request's identity and urgency before and after details load.
final class RequestNeedHero extends StatelessWidget {
  const RequestNeedHero({
    super.key,
    required this.facilityName,
    required this.bloodGroup,
    required this.donationsNeeded,
    required this.isEmergency,
    this.facilityLogoUrl,
    this.facilityInitials = '',
    this.onHelpPressed,
  });

  final String facilityName;

  /// The requesting facility's mark (B99), drawn beside its name when there is one.
  final String? facilityLogoUrl;
  final String facilityInitials;
  final String bloodGroup;
  final int donationsNeeded;
  final bool isEmergency;
  final VoidCallback? onHelpPressed;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final hero = RequestDetailTheme.of(context);
    return ClipRect(
      child: Material(
        color: hero.background,
        child: Stack(
          children: [
            const Positioned.fill(child: _HeroPattern()),
            Padding(
              padding: hero.heroPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _HeroHeader(
                    isEmergency: isEmergency,
                    onHelpPressed: onHelpPressed,
                  ),
                  SizedBox(height: theme.spacing.md),
                  _RequestNeed(
                    facilityName: facilityName,
                    facilityLogoUrl: facilityLogoUrl,
                    facilityInitials: facilityInitials,
                    bloodGroup: bloodGroup,
                    donationsNeeded: donationsNeeded,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

final class _HeroHeader extends StatelessWidget {
  const _HeroHeader({required this.isEmergency, required this.onHelpPressed});

  final bool isEmergency;
  final VoidCallback? onHelpPressed;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(child: _UrgencyChip(isEmergency: isEmergency)),
        if (onHelpPressed != null) ...[
          SizedBox(width: theme.spacing.sm),
          M3EIconButton(
            variant: M3EIconButtonVariant.standard,
            tooltip: l10n.requestDetailsHowYouCanHelp,
            semanticLabel: l10n.requestDetailsHowYouCanHelp,
            onPressed: onHelpPressed,
            icon: const Icon(Symbols.help_rounded, color: Colors.white70),
          ),
        ],
      ],
    );
  }
}

final class _RequestNeed extends StatelessWidget {
  const _RequestNeed({
    required this.facilityName,
    required this.facilityLogoUrl,
    required this.facilityInitials,
    required this.bloodGroup,
    required this.donationsNeeded,
  });

  final String facilityName;
  final String? facilityLogoUrl;
  final String facilityInitials;
  final String bloodGroup;
  final int donationsNeeded;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final hero = RequestDetailTheme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        _BloodGroupShape(label: bloodGroup),
        SizedBox(height: theme.spacing.lg),
        if (FacilityLogoFill.hasMark(
          logoUrl: facilityLogoUrl,
          initials: facilityInitials,
        )) ...[
          FacilityLogo(
            shape: M3EShapeKind.circle,
            extent: 44,
            logoUrl: facilityLogoUrl,
            initials: facilityInitials,
          ),
          SizedBox(height: theme.spacing.sm),
        ],
        Semantics(
          header: true,
          child: Text(
            facilityName,
            textAlign: TextAlign.center,
            style: hero
                .emphasizedTitle(theme)
                ?.copyWith(color: hero.foreground),
          ),
        ),
        SizedBox(height: theme.spacing.xs),
        Text(
          l10n.requestDetailsUnits(donationsNeeded),
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium?.copyWith(color: hero.foreground),
        ),
      ],
    );
  }
}

final class _BloodGroupShape extends StatelessWidget {
  const _BloodGroupShape({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final hero = RequestDetailTheme.of(context);
    final theme = M3ETheme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return Semantics(
      label: l10n.requestDetailsRequestedGroup(label),
      child: ExcludeSemantics(
        child: M3EShapeContainer(
          kind: M3EShapeKind.cookie4Sided,
          width: hero.bloodGroupExtent,
          height: hero.bloodGroupExtent,
          color: hero.bloodGroupSurface,
          child: Center(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineLarge?.copyWith(
                color: hero.onBloodGroupSurface,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

final class _UrgencyChip extends StatelessWidget {
  const _UrgencyChip({required this.isEmergency});

  final bool isEmergency;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final hero = RequestDetailTheme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final label = isEmergency ? l10n.requestsEmergency : l10n.requestsRegular;
    // Status never triggers anything, so the chip stays disabled; the local
    // theme re-maps the disabled roles to the banner foreground at full
    // strength, otherwise M3E dims the label to 38%.
    return Semantics(
      label: label,
      excludeSemantics: true,
      child: M3ETheme(
        data: theme.copyWith(
          colorScheme: theme.colorScheme.copyWith(onSurface: hero.foreground),
          chipTheme: theme.chipTheme.copyWith(
            disabledContentOpacity: 1,
            disabledContainerOpacity: .65,
          ),
        ),
        child: M3EChip(
          type: M3EChipType.assist,
          label: label,
          leading: Icon(
            isEmergency ? Symbols.emergency_rounded : Symbols.schedule_rounded,
            fill: isEmergency ? 1 : 0,
          ),
        ),
      ),
    );
  }
}

/// Decorative shapes stay behind the content and don't intercept taps.
final class _HeroPattern extends StatelessWidget {
  const _HeroPattern();

  @override
  Widget build(BuildContext context) {
    final color = RequestDetailTheme.of(context).pattern;
    return IgnorePointer(
      child: ExcludeSemantics(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final extent = constraints.maxWidth * .36;
            return Stack(
              children: [
                PositionedDirectional(
                  top: -extent * .56,
                  end: -extent * .65,
                  child: M3EShapeContainer.clover4Leaf(
                    width: extent * 1.8,
                    height: extent * 1.8,
                    color: color,
                  ),
                ),
                PositionedDirectional(
                  bottom: -extent * .50,
                  start: -extent * .22,
                  child: M3EShapeContainer.circle(
                    width: extent,
                    height: extent,
                    color: color,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
