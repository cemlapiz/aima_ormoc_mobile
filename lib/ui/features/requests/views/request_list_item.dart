import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../domain/models/request_feed.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../theme/home_card_theme.dart';
import '../../../core/facility_logo.dart';

/// One filled card-list row with the primary action owned by its parent list.
class RequestListItem extends StatelessWidget {
  const RequestListItem({
    super.key,
    required this.request,
    required this.onPressed,
    this.facilityId,
  });

  final RequestSummary request;
  final VoidCallback onPressed;

  /// The directory's API slug, when its name-only feed entry can be matched.
  final String? facilityId;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final colors = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final badgeSize = MediaQuery.textScalerOf(context).scale(56);
    final description = [
      if (request.component.isNotEmpty) request.component,
      l10n.requestDonationsNeeded(request.donationsNeeded),
    ].join(' \u00b7 ');

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: M3EListItem(
            variant: M3ECardVariant.filled,
            appearance: M3EListAppearance.expressive,
            headline: request.facilityName,
            overline: request.isEmergency
                ? l10n.requestsEmergency
                : l10n.requestsRegular,
            supportingText: description,
            onTap: onPressed,
            leading: M3EShapeContainer(
              kind: HomeCardTheme.of(context)
                  .facilityShape(facilityId ?? request.facilityName),
              width: badgeSize,
              height: badgeSize,
              color: request.isEmergency ? colors.primary : colors.secondary,
              child: Center(
                child: Text(
                  request.bloodGroup.label,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: request.isEmergency
                        ? colors.onPrimary
                        : colors.onSecondary,
                  ),
                ),
              ),
            ),
          ),
        ),
        // B99: the requesting facility's mark, when the server sent one (it sends none for a facility that is withheld).
        if (FacilityLogoFill.hasMark(
          logoUrl: request.facilityLogoUrl,
          initials: request.facilityInitials,
        ))
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 4),
            child: FacilityLogo(
              shape: HomeCardTheme.of(
                context,
              ).facilityShape(facilityId ?? request.facilityName),
              extent: 36,
              logoUrl: request.facilityLogoUrl,
              initials: request.facilityInitials,
            ),
          ),
        Padding(
          padding: EdgeInsetsDirectional.only(
            end: theme.listTheme.item.horizontalPadding,
          ),
          child: ExcludeSemantics(
            child: Icon(
              Symbols.chevron_right_rounded,
              size: theme.listTheme.item.resolvedIconSize(),
              color: colors.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}
