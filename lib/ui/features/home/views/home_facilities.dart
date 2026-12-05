import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/donor_models.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../theme/home_card_theme.dart';
import '../view_models/home_facilities_notifier.dart';
import 'directory_feedback.dart';
import 'facility_details_page.dart';
import 'facility_preview_card.dart';
import 'facility_carousel.dart';
import 'home_requests_feedback.dart';
import 'home_card_skeleton.dart';

import 'package:material_symbols_icons/symbols.dart';

/// R5.4: opens facility details from the live directory.
class HomeFacilities extends StatelessWidget {
  const HomeFacilities({super.key, required this.repository});

  final DonorRepository repository;

  @override
  Widget build(BuildContext context) =>
      ProviderScope(child: _FacilitiesRegion(repository: repository));
}

/// Uses the Home directory state to render every facility in a lazy list.
class FacilitiesDirectory extends StatelessWidget {
  const FacilitiesDirectory({super.key, required this.repository});

  final DonorRepository repository;

  @override
  Widget build(BuildContext context) => ProviderScope(
    child: _FacilitiesRegion(repository: repository, preview: false),
  );
}

class _FacilitiesView extends StatelessWidget {
  const _FacilitiesView({required this.repository});

  final DonorRepository repository;

  @override
  Widget build(BuildContext context) {
    final tokens = HomeCardTheme.of(context);
    return Scaffold(
      backgroundColor: M3ETheme.of(context).colorScheme.surfaceContainerLowest,
      appBar: M3EAppBar.top(
        backgroundColor: M3ETheme.of(context)
            .colorScheme
            .surfaceContainerLowest,
        automaticallyImplyLeading: true,
        title: Text(AppLocalizations.of(context)!.homeFacilitiesTitle),
      ),
      body: SafeArea(
        top: false,
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: tokens.facilityDirectoryMaxWidth,
            ),
            child: Padding(
              padding: tokens.cardPadding,
              child: FacilitiesDirectory(repository: repository),
            ),
          ),
        ),
      ),
    );
  }
}

class _FacilitiesRegion extends ConsumerWidget {
  const _FacilitiesRegion({required this.repository, this.preview = true});

  final DonorRepository repository;
  final bool preview;

  void _viewAll(BuildContext context) {
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => _FacilitiesView(repository: repository),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final snapshot = ref.watch(homeFacilitiesProvider(repository));
    final l10n = AppLocalizations.of(context)!;
    final tokens = HomeCardTheme.of(context);
    final notifier = ref.read(homeFacilitiesProvider(repository).notifier);
    final content = switch (snapshot.status) {
      DirectoryStatus.loading when snapshot.facilities.isEmpty =>
        preview
            ? const FacilityCarouselSkeleton()
            : HomeCardSkeleton.facility(label: l10n.homeFacilitiesLoading),
      DirectoryStatus.failed when snapshot.facilities.isEmpty =>
        HomeRequestsFeedback(
          message: l10n.homeFacilitiesError,
          actionLabel: l10n.retry,
          onAction: notifier.refresh,
        ),
      DirectoryStatus.ready ||
      DirectoryStatus.loading ||
      DirectoryStatus.failed => _FacilityDirectoryContent(
        snapshot: snapshot,
        preview: preview,
        onRetry: notifier.refresh,
        onViewAll: () => _viewAll(context),
        onOpen: (id) {
          final facility = notifier.find(id);
          if (facility != null) {
            FacilityDetailsPage.show(context, facility: facility);
          }
        },
      ),
    };
    if (!preview) return content;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _FacilitiesHeader(onViewAll: () => _viewAll(context)),
        SizedBox(height: tokens.spaceMedium),
        content,
      ],
    );
  }
}

class _FacilitiesHeader extends StatelessWidget {
  const _FacilitiesHeader({required this.onViewAll});

  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Row(
      children: [
        Expanded(
          child: Semantics(
            header: true,
            sortKey: const OrdinalSortKey(0),
            child: Text(
              l10n.homeFacilitiesTitle,
              style: M3ETheme.of(context).textTheme.titleLarge,
            ),
          ),
        ),
        Semantics(
          button: true,
          sortKey: const OrdinalSortKey(1),
          child: M3EIconButton(
            variant: M3EIconButtonVariant.standard,
            tooltip: l10n.homeFacilitiesViewAll,
            semanticLabel: l10n.homeFacilitiesViewAll,
            onPressed: onViewAll,
            visualSize: Size.square(HomeCardTheme.of(context).actionExtent),
            icon: const ExcludeSemantics(
              child: Icon(Symbols.arrow_forward_rounded),
            ),
          ),
        ),
      ],
    );
  }
}

class _FacilityDirectoryContent extends StatelessWidget {
  const _FacilityDirectoryContent({
    required this.snapshot,
    required this.onOpen,
    required this.onRetry,
    required this.onViewAll,
    required this.preview,
  });

  final HomeFacilitiesState snapshot;
  final ValueChanged<String> onOpen;
  final VoidCallback onRetry;
  final VoidCallback onViewAll;
  final bool preview;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      mainAxisSize: preview ? MainAxisSize.min : MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (snapshot.status == DirectoryStatus.failed)
          HomeRequestsFeedback(
            message: l10n.homeFacilitiesRefreshError,
            actionLabel: l10n.retry,
            onAction: onRetry,
          ),
        if (snapshot.status == DirectoryStatus.loading)
          Semantics(
            label: l10n.homeFacilitiesLoading,
            liveRegion: true,
            child: ExcludeSemantics(
              child: TickerMode(
                enabled: !MediaQuery.disableAnimationsOf(context),
                child: const M3EProgressIndicator.linear(),
              ),
            ),
          ),
        if (snapshot.facilities.isEmpty)
          DirectoryFeedback(
            status: DirectoryStatus.ready,
            loadingLabel: l10n.homeFacilitiesLoading,
            errorLabel: l10n.homeFacilitiesError,
            emptyLabel: l10n.homeFacilitiesEmpty,
            onRetry: onRetry,
          )
        else if (preview)
          FacilityCarousel(
            facilities: snapshot.facilities,
            onOpen: onOpen,
            onViewAll: onViewAll,
          )
        else
          Expanded(
            child: _FacilityList(
              facilities: snapshot.facilities,
              onOpen: onOpen,
            ),
          ),
      ],
    );
  }
}

class _FacilityList extends StatelessWidget {
  const _FacilityList({required this.facilities, required this.onOpen});

  final List<BloodFacility> facilities;
  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context) => ListView.separated(
    itemCount: facilities.length,
    separatorBuilder: (_, _) => SizedBox(height: HomeCardTheme.of(context).spaceMedium),
    itemBuilder: (context, index) => FacilityPreviewCard(
      key: ValueKey(facilities[index].id),
      facility: facilities[index],
      onOpen: onOpen,
    ),
  );
}
