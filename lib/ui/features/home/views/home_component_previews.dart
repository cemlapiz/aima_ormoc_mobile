import 'package:flutter/widget_previews.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/services/demo_donor_data_service.dart';
import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/donor_session.dart';
import 'donor_home_view.dart';
import '../../../../domain/models/request_feed.dart';
import '../../../core/app_theme.dart';
import '../../../../l10n/app_localizations.dart';
import '../../drives/views/blood_drive_preview_card.dart';
import '../../drives/views/drive_details_page.dart';
import '../../requests/views/request_list_item.dart';

Widget homePreviewLight(Widget child) => M3EMaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  data: buildAppTheme(),
  theme: buildMaterialTheme(),
  darkTheme: buildMaterialTheme(isDark: true),
  dynamicColoring: false,
  home: Scaffold(
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: child,
    ),
  ),
);

Widget homePreviewDark(Widget child) => M3EMaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  data: buildAppTheme(isDark: true),
  theme: buildMaterialTheme(),
  darkTheme: buildMaterialTheme(isDark: true),
  initialTheme: Brightness.dark,
  dynamicColoring: false,
  home: Scaffold(
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: child,
    ),
  ),
);

@Preview(
  name: 'Requests · narrow',
  group: 'Home',
  size: Size(320, 640),
  wrapper: homePreviewLight,
)
@Preview(
  name: 'Requests · dark',
  group: 'Home',
  size: Size(390, 640),
  wrapper: homePreviewDark,
)
@Preview(
  name: 'Requests · large text',
  group: 'Home',
  size: Size(320, 800),
  textScaleFactor: 1.8,
  wrapper: homePreviewLight,
)
Widget homeRequestsPreview() {
  final requests = DemoDonorDataService().getBloodRequests();
  return Column(
    children: [
      for (final request in requests.take(3)) ...[
        RequestListItem(request: request.summary, onPressed: () {}),
        const SizedBox(height: 4),
      ],
    ],
  );
}

@Preview(
  name: 'Drive · narrow',
  group: 'Home',
  size: Size(320, 740),
  wrapper: homePreviewLight,
)
@Preview(
  name: 'Drive · dark',
  group: 'Home',
  size: Size(390, 740),
  wrapper: homePreviewDark,
)
@Preview(
  name: 'Drive · large text',
  group: 'Home',
  size: Size(320, 1000),
  textScaleFactor: 1.8,
  wrapper: homePreviewLight,
)
Widget homeDrivePreview() {
  final repository = DemoDonorRepository(DemoDonorDataService());
  return ListenableBuilder(
    listenable: repository,
    builder: (context, child) {
      final drive = repository.getBloodDrives().first;
      return BloodDrivePreviewCard(
        drive: drive,
        repository: repository,
        onPressed: () => DriveDetailsPage.show(
          context,
          drive: drive,
          repository: repository,
        ),
      );
    },
  );
}

@Preview(name: 'Home colors - light', group: 'Home', size: Size(390, 844))
@Preview(name: 'Home colors - narrow', group: 'Home', size: Size(320, 740))
@Preview(
  name: 'Home colors - large text',
  group: 'Home',
  size: Size(320, 900),
  textScaleFactor: 1.8,
)
Widget homeColorsLightPreview() => _homeColorsPreview(false);

@Preview(name: 'Home colors - dark', group: 'Home', size: Size(390, 844))
@Preview(name: 'Home colors - wide dark', group: 'Home', size: Size(800, 900))
Widget homeColorsDarkPreview() => _homeColorsPreview(true);

Widget _homeColorsPreview(bool isDark) => M3EMaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  data: buildAppTheme(isDark: isDark),
  theme: buildMaterialTheme(),
  darkTheme: buildMaterialTheme(isDark: true),
  initialTheme: isDark ? Brightness.dark : Brightness.light,
  dynamicColoring: false,
  home: DonorHomeView(
    session: const DonorSession(
      displayName: 'Juan Dela Cruz',
      email: 'preview@example.com',
      bloodType: 'AB+',
      eligibilityStatus: 'eligible',
    ),
    repository: DemoDonorRepository(DemoDonorDataService()),
    onSignOut: () {},
    onDeactivate: (_) async => null,
    onStopUsingData: (_) async => null,
    isDarkMode: isDark,
    onToggleTheme: () {},
  ),
);
