import 'dart:async';

import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/request_feed.dart';
import 'request_details_page.dart';
import 'request_details_route.dart';
import 'request_list_item.dart';

/// Filled, segmented card-list rows that slide into request details.
class RequestCardList extends StatelessWidget {
  const RequestCardList({
    super.key,
    required this.requests,
    required this.repository,
    required this.donorBloodType,
    this.onGone,
    this.facilityIdForName,
    this.sliver = false,
  });

  final List<RequestSummary> requests;
  final DonorRepository repository;
  final String donorBloodType;
  final VoidCallback? onGone;
  final String? Function(String name)? facilityIdForName;
  final bool sliver;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    void openDetails(int index) {
      unawaited(
        Navigator.of(context).push<void>(
          RequestDetailsRoute(
            context: context,
            page: RequestDetailsPage(
              repository: repository,
              summary: requests[index],
              donorBloodType: donorBloodType,
              onGone: () {
                if (context.mounted) onGone?.call();
              },
            ),
          ),
        ),
      );
    }

    Widget itemBuilder(BuildContext context, int index) {
      final request = requests[index];
      return RequestListItem(
        key: ValueKey(request.reference),
        request: request,
        facilityId: facilityIdForName?.call(request.facilityName),
        onPressed: () => openDetails(index),
      );
    }

    return M3ETheme(
      data: theme.copyWith(
        listTheme: theme.listTheme.copyWith(
          item: theme.listTheme.item.copyWith(
            style: M3EListStyle.segmented,
            appearance: M3EListAppearance.expressive,
          ),
        ),
      ),
      child: sliver
          ? M3EList.sliver(
              itemCount: requests.length,
              itemBuilder: itemBuilder,
              variant: M3ECardVariant.filled,
              color: theme.colorScheme.surface,
              onTap: openDetails,
            )
          : M3EList(
              itemCount: requests.length,
              itemBuilder: itemBuilder,
              variant: M3ECardVariant.filled,
              color: theme.colorScheme.surface,
              onTap: openDetails,
            ),
    );
  }
}
