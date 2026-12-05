import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/app_localizations.dart';
import '../view_models/request_list_selection.dart';

/// Applies draft filters or immediately resets them and closes the sheet.
class RequestFilterSheet extends StatefulWidget {
  const RequestFilterSheet({
    super.key,
    required this.filter,
    required this.facilities,
  });

  final RequestListFilter filter;
  final List<String> facilities;

  @override
  State<RequestFilterSheet> createState() => _RequestFilterSheetState();
}

class _RequestFilterSheetState extends State<RequestFilterSheet> {
  late RequestUrgency _urgency = widget.filter.urgency;
  late String? _facility = widget.filter.facilityName;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final text = Theme.of(context).textTheme;
    final facilities = {...widget.facilities, ?_facility}.toList()..sort();
    return SingleChildScrollView(
      padding: const EdgeInsetsDirectional.fromSTEB(24, 0, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l10n.requestsFilterTitle, style: text.titleLarge),
          const SizedBox(height: 24),
          Text(l10n.requestsUrgency, style: text.titleSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final urgency in RequestUrgency.values)
                FilterChip(
                  label: Text(switch (urgency) {
                    RequestUrgency.all => l10n.requestsAll,
                    RequestUrgency.emergency => l10n.requestsEmergency,
                    RequestUrgency.regular => l10n.requestsRegular,
                  }),
                  selected: _urgency == urgency,
                  onSelected: (_) => setState(() => _urgency = urgency),
                ),
            ],
          ),
          const SizedBox(height: 24),
          DropdownButtonFormField<String>(
            key: ValueKey(_facility),
            initialValue: _facility ?? '',
            isExpanded: true,
            itemHeight: null,
            decoration: InputDecoration(labelText: l10n.requestsFacility),
            items: [
              DropdownMenuItem(
                value: '',
                child: Text(l10n.requestsAllFacilities),
              ),
              for (final facility in facilities)
                DropdownMenuItem(value: facility, child: Text(facility)),
            ],
            onChanged: (facility) =>
                setState(() => _facility = facility == '' ? null : facility),
          ),
          const SizedBox(height: 24),
          M3EButton(
            onPressed: () => Navigator.of(context).pop(
              RequestListFilter(urgency: _urgency, facilityName: _facility),
            ),
            child: Text(l10n.requestsApplyFilters),
          ),
          const SizedBox(height: 8),
          M3EButton(
            style: M3EButtonStyle.text,
            onPressed: () =>
                Navigator.of(context).pop(const RequestListFilter()),
            child: Text(l10n.requestsResetFilters),
          ),
        ],
      ),
    );
  }
}

/// A checked choice immediately applies the requested local ordering.
class RequestSortSheet extends StatelessWidget {
  const RequestSortSheet({super.key, required this.order});

  final RequestSortOrder order;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            child: Text(
              l10n.requestsSortTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          for (final choice in RequestSortOrder.values)
            ListTile(
              title: Text(switch (choice) {
                RequestSortOrder.recommended => l10n.requestsSortDefault,
                RequestSortOrder.mostNeeded => l10n.requestsSortMostNeeded,
                RequestSortOrder.facilityName => l10n.requestsSortFacility,
              }),
              selected: choice == order,
              trailing: choice == order
                  ? const ExcludeSemantics(child: Icon(Symbols.check_rounded))
                  : null,
              onTap: () => Navigator.of(context).pop(choice),
            ),
        ],
      ),
    );
  }
}
