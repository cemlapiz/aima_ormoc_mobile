import 'package:aima_ormoc_mobile/data/repositories/donor_repository.dart';
import 'package:aima_ormoc_mobile/domain/models/donor_models.dart';
import 'package:aima_ormoc_mobile/domain/models/request_feed.dart';
import 'package:aima_ormoc_mobile/l10n/app_localizations.dart';
import 'package:aima_ormoc_mobile/ui/core/app_theme.dart';
import 'package:aima_ormoc_mobile/ui/features/requests/views/requests_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

RequestSummary _summary(String reference, String facility) => RequestSummary(
  reference: reference,
  facilityName: facility,
  bloodGroup: BloodGroup.oPositive,
  donationsNeeded: 1,
  donationsOngoing: 0,
  unitsReadyOnSite: 0,
  status: 'PENDING',
  isEmergency: false,
);

final class _TwoListsRepository extends Fake implements DonorRepository {
  @override
  Future<RequestFeedPage> loadBloodRequestFeed({int page = 1}) async =>
      RequestFeedPage(
        requests: [_summary('MINE', 'Mine Bank')],
        page: 1,
        lastPage: 1,
        total: 1,
      );

  @override
  Future<RequestFeedPage> loadAllBloodRequests({int page = 1}) async =>
      RequestFeedPage(
        requests: [_summary('OTHER', 'Other Bank')],
        page: 1,
        lastPage: 1,
        total: 1,
      );
}

final class _EmptyRepository extends Fake implements DonorRepository {
  @override
  Future<RequestFeedPage> loadBloodRequestFeed({int page = 1}) async =>
      RequestFeedPage(requests: const [], page: 1, lastPage: 1, total: 0);

  @override
  Future<RequestFeedPage> loadAllBloodRequests({int page = 1}) async =>
      RequestFeedPage(requests: const [], page: 1, lastPage: 1, total: 0);
}

Widget _host(Widget child) => ProviderScope(
  child: M3EMaterialApp(
    data: buildAppTheme(),
    theme: buildMaterialTheme(),
    dynamicColoring: false,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(body: child),
  ),
);

void main() {
  testWidgets('the Requests screen switches between For you and All requests', (
    tester,
  ) async {
    final repository = _TwoListsRepository();
    await tester.pumpWidget(
      _host(
        RequestsView(
          repository: repository,
          isDarkMode: false,
          donorBloodType: 'O+',
          searchController: M3ESearchController(),
          allSearchController: M3ESearchController(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('For you').first, findsOneWidget);
    expect(find.text('All requests').first, findsOneWidget);
    expect(find.text('Mine Bank'), findsOneWidget);
    expect(find.text('Other Bank'), findsNothing);

    await tester.tap(find.text('All requests').first);
    await tester.pumpAndSettle();

    expect(find.text('Other Bank'), findsOneWidget);
    expect(find.text('Mine Bank'), findsNothing);
  });

  testWidgets('an empty All requests list has its own empty state', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(
        RequestsView(
          repository: _EmptyRepository(),
          isDarkMode: false,
          donorBloodType: 'O+',
          searchController: M3ESearchController(),
          allSearchController: M3ESearchController(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('All requests').first);
    await tester.pumpAndSettle();

    expect(find.text('No requests to show'), findsOneWidget);
  });

  testWidgets('the attached search controller follows the selected mode', (
    tester,
  ) async {
    final forYou = M3ESearchController();
    final all = M3ESearchController();
    await tester.pumpWidget(
      _host(
        RequestsView(
          repository: _TwoListsRepository(),
          isDarkMode: false,
          donorBloodType: 'O+',
          searchController: forYou,
          allSearchController: all,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(forYou.isAttached, isTrue);
    expect(all.isAttached, isFalse);

    await tester.tap(find.text('All requests').first);
    await tester.pumpAndSettle();

    expect(all.isAttached, isTrue);
    expect(forYou.isAttached, isFalse);
  });
}
