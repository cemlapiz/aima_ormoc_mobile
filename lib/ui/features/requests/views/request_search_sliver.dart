import 'package:flutter/services.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/app_localizations.dart';

/// Keeps the search pill and its controls in the feed's normal scroll flow.
class RequestSearchSliver extends StatelessWidget {
  const RequestSearchSliver({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.suggestionsBuilder,
    required this.onFilter,
    required this.onSort,
    required this.hasFilters,
    required this.hasSort,
  });

  final M3ESearchController controller;
  final ValueChanged<String> onChanged;
  final M3ESearchSuggestionsBuilder suggestionsBuilder;
  final VoidCallback onFilter;
  final VoidCallback onSort;
  final bool hasFilters;
  final bool hasSort;

  @override
  Widget build(BuildContext context) {
    final colors = M3ETheme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: M3ESearchAnchor(
          searchController: controller,
          viewHintText: l10n.requestsSearchHint,
          viewOnChanged: onChanged,
          viewStyle: M3ESearchViewStyle.contained,
          suggestionsBuilder: suggestionsBuilder,
          builder: (context, controller) => CallbackShortcuts(
            bindings: {
              const SingleActivator(LogicalKeyboardKey.enter):
                  controller.openView,
              const SingleActivator(LogicalKeyboardKey.numpadEnter):
                  controller.openView,
              const SingleActivator(LogicalKeyboardKey.space):
                  controller.openView,
            },
            child: M3ESearchBar(
              controller: controller,
              hintText: l10n.requestsSearchHint,
              readOnly: true,
              onTap: controller.openView,
              margin: 0,
              focusedMargin: 0,
              expandOnFocus: false,
              constraints: const BoxConstraints(minHeight: 56),
              backgroundColor: WidgetStatePropertyAll(
                colors.surfaceContainerLow,
              ),
              padding: const WidgetStatePropertyAll(
                EdgeInsets.symmetric(horizontal: 12),
              ),
              trailing: [
                Semantics(
                  selected: hasFilters,
                  child: M3EIconButton(
                    tooltip: l10n.requestsFilterTitle,
                    semanticLabel: l10n.requestsFilterTitle,
                    variant: M3EIconButtonVariant.standard,
                    icon: Icon(
                      Symbols.filter_alt_rounded,
                      fill: hasFilters ? 1 : 0,
                      color: hasFilters ? colors.primary : null,
                    ),
                    onPressed: onFilter,
                  ),
                ),
                Semantics(
                  selected: hasSort,
                  child: M3EIconButton(
                    tooltip: l10n.requestsSortTitle,
                    semanticLabel: l10n.requestsSortTitle,
                    variant: M3EIconButtonVariant.standard,
                    icon: Icon(
                      hasSort
                          ? Symbols.sort_rounded
                          : Symbols.swap_vert_rounded,
                      color: hasSort ? colors.primary : null,
                    ),
                    onPressed: onSort,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
