import 'package:gap/gap.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/help_content.dart';
import '../../../core/app_theme.dart';

import 'package:material_symbols_icons/symbols.dart';

/// R6.3: the FAQ and the donation guide, the same text as the guest pages and the donor panel's Help page: the server
/// holds the one copy. The FAQ can be searched and filtered by topic as on the web.
class HelpView extends StatefulWidget {
  const HelpView({
    super.key,
    required this.repository,
    this.isDarkMode = false,
  });

  final DonorRepository repository;
  final bool isDarkMode;

  @override
  State<HelpView> createState() => _HelpViewState();
}

class _HelpViewState extends State<HelpView> {
  late Future<HelpContent> _help;
  final _searchController = TextEditingController();
  final _searchFocus = FocusNode();
  String? _category;

  @override
  void initState() {
    super.initState();
    _help = widget.repository.loadHelp();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  void _reload() {
    setState(() => _help = widget.repository.loadHelp());
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDarkMode;
    final theme = M3ETheme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceContainerLowest,
      appBar: M3EAppBar.top(
        backgroundColor: theme.colorScheme.surfaceContainerLowest,
        leading: M3EIconButton(
          variant: M3EIconButtonVariant.standard,
          semanticLabel: MaterialLocalizations.of(context).backButtonTooltip,
          icon: Icon(Icons.adaptive.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text('Help', style: theme.typography.emphasized.titleLarge),
        actions: [
          M3EIconButton(
            variant: M3EIconButtonVariant.standard,
            semanticLabel: 'Search questions',
            icon: const Icon(Symbols.search_rounded),
            onPressed: () => _searchFocus.requestFocus(),
          ),
        ],
      ),
      body: SafeArea(
        child: FutureBuilder<HelpContent>(
          future: _help,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: M3ELoadingIndicator(size: 32));
            }
            final help = snapshot.data;
            if (snapshot.hasError || help == null) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'The help could not be loaded.',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary(isDark),
                        ),
                      ),
                      const Gap(16),
                      M3EButton(
                        onPressed: _reload,
                        style: M3EButtonStyle.outlined,
                        child: const Text('Try again'),
                      ),
                    ],
                  ),
                ),
              );
            }
            return ListView(
              padding: const EdgeInsets.all(24),
              children: [
                ..._faq(help, isDark),
                const Gap(28),
                ..._guide(help, isDark),
              ],
            );
          },
        ),
      ),
    );
  }

  List<Widget> _faq(HelpContent help, bool isDark) {
    final theme = M3ETheme.of(context);
    final faqs = help.filter(
      category: _category,
      query: _searchController.text,
    );

    return [
      _heading('Frequently asked questions', isDark),
      const Gap(12),
      M3ETextField(
        controller: _searchController,
        focusNode: _searchFocus,
        label: 'Search questions',
        leading: const Icon(Symbols.search_rounded),
        textInputAction: TextInputAction.search,
        onChanged: (_) => setState(() {}),
        theme: M3ETextFieldTheme(
          colors: M3ETextFieldColorTheme(
            containerColor: WidgetStatePropertyAll<Color?>(
              theme.colorScheme.surfaceContainerLowest,
            ),
          ),
        ),
      ),
      const Gap(12),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            M3EChip(
              label: 'All questions',
              type: M3EChipType.filter,
              selected: _category == null,
              onPressed: () => setState(() => _category = null),
            ),
            for (final category in help.categories) ...[
              const Gap(8),
              M3EChip(
                label: category,
                type: M3EChipType.filter,
                selected: _category == category,
                onPressed: () => setState(() => _category = category),
              ),
            ],
          ],
        ),
      ),
      const Gap(12),
      if (faqs.isEmpty)
        M3ECard(
          variant: M3ECardVariant.filled,
          elevation: 0,
          color: theme.colorScheme.surface,
          padding: const EdgeInsets.all(24),
          child: Text(
            'No matching questions. Try a different term or show every question.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary(isDark),
            ),
          ),
        )
      else
        // Material's ExpansionTile: material_3_expressive has no expandable list item.
        for (final faq in faqs)
          Padding(
            padding: const EdgeInsetsDirectional.only(bottom: 8),
            child: M3ECard(
              variant: M3ECardVariant.filled,
              elevation: 0,
              color: theme.colorScheme.surface,
              padding: EdgeInsets.zero,
              child: ExpansionTile(
                shape: const Border(),
                collapsedShape: const Border(),
                title: Text(
                  faq.question,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: AppColors.text(isDark),
                  ),
                ),
                childrenPadding: const EdgeInsetsDirectional.fromSTEB(
                  16,
                  0,
                  16,
                  16,
                ),
                expandedCrossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    faq.answer,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary(isDark),
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
    ];
  }

  List<Widget> _guide(HelpContent help, bool isDark) {
    final theme = M3ETheme.of(context);
    return [
      _heading('Can I donate today?', isDark),
      const Gap(4),
      Text(
        'Basic requirements for a standard whole blood donation.',
        style: theme.textTheme.bodyMedium?.copyWith(
          color: AppColors.textSecondary(isDark),
        ),
      ),
      const Gap(12),
      for (final item in help.requirements)
        Padding(
          padding: const EdgeInsetsDirectional.only(bottom: 8),
          child: M3ECard(
            variant: M3ECardVariant.filled,
            elevation: 0,
            color: theme.colorScheme.surface,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: theme.typography.emphasized.titleSmall.copyWith(
                    color: AppColors.text(isDark),
                  ),
                ),
                const Gap(4),
                Text(
                  item.description,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary(isDark),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ),
      const Gap(20),
      _heading('What to expect on donation day', isDark),
      const Gap(12),
      for (final phase in help.phases) ...[
        Text(
          phase,
          style: theme.typography.emphasized.bodyMedium.copyWith(
            color: AppColors.textSecondary(isDark),
          ),
        ),
        const Gap(8),
        for (final step in help.steps.where((s) => s.phase == phase))
          Padding(
            padding: const EdgeInsetsDirectional.only(bottom: 8),
            child: M3ECard(
              variant: M3ECardVariant.filled,
              elevation: 0,
              color: theme.colorScheme.surface,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${step.step}. ${step.title}',
                    style: theme.typography.emphasized.titleSmall.copyWith(
                      color: AppColors.text(isDark),
                    ),
                  ),
                  const Gap(4),
                  Text(
                    step.description,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary(isDark),
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ),
        const Gap(8),
      ],
    ];
  }

  Widget _heading(String text, bool isDark) {
    final theme = M3ETheme.of(context);
    return Text(
      text,
      style: theme.typography.emphasized.titleLarge.copyWith(
        color: AppColors.text(isDark),
      ),
    );
  }
}
