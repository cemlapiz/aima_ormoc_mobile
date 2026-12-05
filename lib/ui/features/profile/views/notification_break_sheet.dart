import 'package:flutter/services.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../domain/models/notification_choices.dart';
import '../../../../l10n/app_localizations.dart';

/// Lets donors choose a duration for their notification break.
final class NotificationBreakSheet extends StatefulWidget {
  const NotificationBreakSheet({super.key, required this.onStart});

  /// Starts the break and returns the reason if the server refuses it.
  final Future<String?> Function(int amount, BreakUnit unit) onStart;

  @override
  State<NotificationBreakSheet> createState() => _NotificationBreakSheetState();
}

final class _NotificationBreakSheetState extends State<NotificationBreakSheet> {
  static final _wholeNumber = RegExp(r'^[0-9]*$');

  final _form = GlobalKey<FormState>();
  final _amount = TextEditingController(text: '$defaultBreakAmount');
  BreakUnit _unit = defaultBreakUnit;
  bool _submitting = false;
  String? _error;

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  Future<void> _start() async {
    if (_submitting || _form.currentState?.validate() != true) return;
    final amount = int.parse(_amount.text);
    FocusScope.of(context).unfocus();
    setState(() {
      _submitting = true;
      _error = null;
    });
    final refusal = await widget.onStart(amount, _unit);
    if (!mounted) return;
    if (refusal == null) {
      Navigator.of(context).pop(true);
      return;
    }
    setState(() {
      _submitting = false;
      _error = refusal;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = M3ETheme.of(context);
    final error = _error;
    return PopScope(
      canPop: !_submitting,
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsetsDirectional.fromSTEB(24, 4, 24, 24),
            child: Form(
              key: _form,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      l10n.settingsStartBreak,
                      style: theme.typography.emphasized.titleLarge,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.settingsChooseBreakDuration,
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _amount,
                    enabled: !_submitting,
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.done,
                    inputFormatters: [
                      TextInputFormatter.withFunction(
                        (previous, next) =>
                            _wholeNumber.hasMatch(next.text) ? next : previous,
                      ),
                    ],
                    decoration: InputDecoration(
                      labelText: l10n.settingsBreakAmount,
                      border: const OutlineInputBorder(),
                    ),
                    validator: (value) => (int.tryParse(value ?? '') ?? 0) < 1
                        ? l10n.settingsBreakAmountInvalid
                        : null,
                    onChanged: (_) {
                      if (_error != null) setState(() => _error = null);
                    },
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.settingsBreakUnit,
                    style: theme.typography.emphasized.labelLarge,
                  ),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final unit in BreakUnit.values)
                        M3EChip(
                          type: M3EChipType.filter,
                          label: switch (unit) {
                            BreakUnit.days => l10n.settingsBreakDays,
                            BreakUnit.weeks => l10n.settingsBreakWeeks,
                            BreakUnit.months => l10n.settingsBreakMonths,
                          },
                          selected: _unit == unit,
                          onPressed: _submitting
                              ? null
                              : () => setState(() {
                                  _unit = unit;
                                  _error = null;
                                }),
                        ),
                    ],
                  ),
                  if (error != null) ...[
                    const SizedBox(height: 12),
                    Semantics(
                      liveRegion: true,
                      child: Text(
                        error,
                        style: TextStyle(color: theme.colorScheme.error),
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: Wrap(
                      alignment: WrapAlignment.end,
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        M3EButton.text(
                          onPressed: _submitting
                              ? null
                              : () => Navigator.of(context).pop(),
                          child: Text(l10n.settingsCancel),
                        ),
                        M3EButton(
                          onPressed: _submitting ? null : _start,
                          child: Text(
                            _submitting
                                ? l10n.settingsBreakStarting
                                : l10n.settingsConfirmBreak,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
