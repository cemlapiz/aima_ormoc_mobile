import 'dart:math' as math;

import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../domain/models/donor_models.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../theme/home_card_theme.dart';

/// Previews the facility's published supply, a card to a blood group, in a horizontal carousel.
final class FacilityBloodSupply extends StatelessWidget {
  /// Displays the blood groups in the order the directory publishes them.
  const FacilityBloodSupply({super.key, required this.groups});

  /// The published blood groups, each with its components.
  final List<FacilityScarcityGroup> groups;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = M3ETheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: theme.spacing.sm,
      children: [
        _BloodSupplyHeader(groups: groups),
        if (groups.isEmpty)
          Text(l10n.facilityBloodSupplyEmpty, style: theme.textTheme.bodyMedium)
        else
          _BloodSupplyCarousel(groups: groups),
      ],
    );
  }
}

const _previewLimit = 5;

final class _BloodSupplyHeader extends StatelessWidget {
  const _BloodSupplyHeader({required this.groups});

  final List<FacilityScarcityGroup> groups;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = M3ETheme.of(context);
    final tokens = HomeCardTheme.of(context);
    return Row(
      children: [
        Expanded(
          child: Semantics(
            header: true,
            child: Text(
              l10n.facilityBloodSupply,
              style: theme.typography.emphasized.titleMedium,
            ),
          ),
        ),
        if (groups.length > _previewLimit)
          M3EButton(
            onPressed: () => Navigator.of(context).push<void>(
              MaterialPageRoute<void>(
                builder: (_) => _AllBloodSupplyPage(groups: groups),
              ),
            ),
            style: M3EButtonStyle.text,
            size: M3EButtonSize.sm.copyWith(
              hPadding: 0,
              height: tokens.actionExtent,
            ),
            child: Text(l10n.facilityBloodSupplySeeMore),
          ),
      ],
    );
  }
}

final class _BloodSupplyCarousel extends StatelessWidget {
  const _BloodSupplyCarousel({required this.groups});

  final List<FacilityScarcityGroup> groups;

  @override
  Widget build(BuildContext context) {
    final tokens = HomeCardTheme.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = math.min(constraints.maxWidth * .82, 260.0);
        // Five previews share a content-driven height, including at large text.
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsetsDirectional.only(bottom: tokens.spaceMedium),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: tokens.spaceMedium,
            children: [
              for (final group in groups.take(_previewLimit))
                SizedBox(
                  width: width,
                  child: _BloodSupplyCard(group: group),
                ),
            ],
          ),
        );
      },
    );
  }
}

final class _AllBloodSupplyPage extends StatefulWidget {
  const _AllBloodSupplyPage({required this.groups});

  final List<FacilityScarcityGroup> groups;

  @override
  State<_AllBloodSupplyPage> createState() => _AllBloodSupplyPageState();
}

final class _AllBloodSupplyPageState extends State<_AllBloodSupplyPage> {
  ScarcityUrgency? _filter;

  bool _matches(FacilityScarcityGroup group) =>
      _filter == null || group.urgency == _filter;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final colors = theme.colorScheme;
    final tokens = HomeCardTheme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final surface = colors.surfaceContainerLowest;
    final shown = widget.groups.where(_matches).toList();
    final shortages = widget.groups
        .where((group) => group.urgency != ScarcityUrgency.adequate)
        .length;
    return Scaffold(
      backgroundColor: surface,
      appBar: M3EAppBar.top(
        backgroundColor: surface,
        leading: const BackButton(),
        titleText: l10n.facilityBloodSupply,
      ),
      body: SafeArea(
        top: false,
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: tokens.facilityDirectoryMaxWidth,
            ),
            child: ListView(
              padding: tokens.cardPadding,
              children: [
                Text(
                  l10n.facilityBloodSupplyShortages(shortages),
                  style: theme.typography.emphasized.bodyMedium,
                ),
                SizedBox(height: tokens.spaceSmall),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    M3EChip(
                      type: M3EChipType.filter,
                      label: l10n.facilityBloodSupplyFilterAll,
                      selected: _filter == null,
                      onPressed: () => setState(() => _filter = null),
                    ),
                    for (final urgency in ScarcityUrgency.values)
                      if (widget.groups.any((group) => group.urgency == urgency))
                        M3EChip(
                          type: M3EChipType.filter,
                          label: _urgencyLabel(urgency, l10n),
                          selected: _filter == urgency,
                          onPressed: () => setState(() => _filter = urgency),
                        ),
                  ],
                ),
                SizedBox(height: tokens.spaceMedium),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final gap = tokens.spaceMedium;
                    // Two columns while labels fit; one column once large text
                    // needs the full width.
                    final columns =
                        MediaQuery.textScalerOf(context).scale(16) > 24 ? 1 : 2;
                    final width =
                        (constraints.maxWidth - gap * (columns - 1)) / columns;
                    return Wrap(
                      spacing: gap,
                      runSpacing: gap,
                      children: [
                        for (final group in shown)
                          SizedBox(
                            width: width,
                            child: _BloodSupplyCard(group: group),
                          ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

final class _BloodSupplyCard extends StatelessWidget {
  const _BloodSupplyCard({required this.group});

  final FacilityScarcityGroup group;

  @override
  Widget build(BuildContext context) {
    final tokens = HomeCardTheme.of(context);
    return M3ECard(
      variant: M3ECardVariant.filled,
      color: tokens.facilitySurface,
      borderRadius: tokens.cardRadius,
      padding: tokens.cardPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SupplyGraphic(bloodGroup: group.bloodGroup, urgency: group.urgency),
          SizedBox(height: tokens.spaceMedium),
          _UrgencyStatus(urgency: group.urgency),
          SizedBox(height: tokens.facilityIdentityGap),
          // One compact row to a component: an icon when it is critical, its name and its units (B188).
          for (final line in group.lines) _SupplyLineRow(line: line),
        ],
      ),
    );
  }
}

/// A component of a blood group: a warning icon when it is critical (its place stays empty otherwise, so the names line up),
/// then "Whole blood — 0 units". A screen reader hears the server's full wording.
final class _SupplyLineRow extends StatelessWidget {
  const _SupplyLineRow({required this.line});

  final FacilityScarcityLine line;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final colors = theme.colorScheme;
    final tokens = HomeCardTheme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final units = line.units == null
        ? line.text
        : l10n.facilityBloodSupplyUnits(line.units!);
    return Semantics(
      label: l10n.facilityBloodSupplyLine(line.component, line.text),
      child: ExcludeSemantics(
        child: Padding(
          padding: EdgeInsetsDirectional.only(top: tokens.spaceSmall),
          child: Row(
            spacing: tokens.spaceSmall,
            children: [
              SizedBox.square(
                dimension: 24,
                child: line.isCritical
                    ? DecoratedBox(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: colors.errorContainer,
                        ),
                        child: Center(
                          child: Icon(
                            Symbols.warning_rounded,
                            size: 16,
                            color: colors.onErrorContainer,
                          ),
                        ),
                      )
                    : null,
              ),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    text: line.component,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: tokens.onFacilitySurface,
                    ),
                    children: [
                      TextSpan(
                        text: ' — $units',
                        style: line.isCritical
                            ? theme.typography.emphasized.bodyMedium.copyWith(
                                color: tokens.onFacilitySurface,
                              )
                            : theme.textTheme.bodyMedium?.copyWith(
                                color: tokens.facilitySupporting,
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
final class _SupplyGraphic extends StatelessWidget {
  const _SupplyGraphic({required this.bloodGroup, required this.urgency});

  final String bloodGroup;
  final ScarcityUrgency urgency;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final colors = theme.colorScheme;
    final tokens = HomeCardTheme.of(context);
    final (background, foreground) = switch (urgency) {
      ScarcityUrgency.critical => (colors.primary, colors.onPrimary),
      ScarcityUrgency.low => (
        colors.secondaryContainer,
        colors.onSecondaryContainer,
      ),
      ScarcityUrgency.adequate => (
        tokens.facilityIllustration,
        tokens.onFacilityIllustration,
      ),
    };
    return Center(
      child: M3EShapeContainer(
        kind: M3EShapeKind.clover4Leaf,
        color: background,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 80, minHeight: 80),
          child: Center(
            widthFactor: 1,
            heightFactor: 1,
            child: Padding(
              padding: EdgeInsetsDirectional.all(tokens.spaceSmall),
              child: bloodGroup.isEmpty
                  ? ExcludeSemantics(
                      child: Icon(
                        Symbols.bloodtype_rounded,
                        size: 32,
                        color: foreground,
                      ),
                    )
                  : Text(
                      bloodGroup,
                      textAlign: TextAlign.center,
                      style: theme.typography.emphasized.titleMedium.copyWith(
                        color: foreground,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

final class _UrgencyStatus extends StatelessWidget {
  const _UrgencyStatus({required this.urgency});

  final ScarcityUrgency urgency;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final colors = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final color = switch (urgency) {
      ScarcityUrgency.critical => colors.onErrorContainer,
      ScarcityUrgency.low => colors.onTertiaryContainer,
      ScarcityUrgency.adequate => colors.onSecondaryContainer,
    };
    return Text(
      _urgencyLabel(urgency, l10n),
      textAlign: TextAlign.center,
      style: theme.typography.emphasized.bodyMedium.copyWith(color: color),
    );
  }
}

String _urgencyLabel(ScarcityUrgency urgency, AppLocalizations l10n) =>
    switch (urgency) {
      ScarcityUrgency.critical => l10n.facilityBloodSupplyCritical,
      ScarcityUrgency.low => l10n.facilityBloodSupplyLow,
      ScarcityUrgency.adequate => l10n.facilityBloodSupplyAdequate,
    };
