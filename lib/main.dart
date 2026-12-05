import 'dart:async';

import 'package:device_preview/device_preview.dart';
import 'package:device_preview/presets.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workmanager/workmanager.dart';

import 'app.dart';
import 'core/background/location_refresh_scheduler.dart';
import 'core/background/location_refresh_task.dart';
import 'core/network/api_client.dart';
import 'core/platform/device_position.dart';
import 'core/push/firebase_push_messaging.dart';
import 'core/push/push_tap_inbox.dart';
import 'data/location_refresh_coordinator.dart';
import 'data/push_registration_coordinator.dart';
import 'data/repositories/authentication_repository.dart';
import 'data/repositories/donor_repository.dart';
import 'data/services/api_donor_service.dart';
import 'data/services/demo_donor_data_service.dart';

Future<void> main() async {
  DevicePreview.enable(enabled: kDebugMode);
  WidgetsFlutterBinding.ensureInitialized();
  if (kDebugMode) {
    await DevicePreview.controller.applyPreset(DevicePresets.iPhone16);
  }
  final donorDataService = DemoDonorDataService();
  final apiService = ApiDonorService(client: ApiClient());
  final authenticationRepository = ApiAuthenticationRepository(
    apiService: apiService,
  );
  await authenticationRepository.restoreSession();

  // The automatic location refresh (R2.8, B126b): the phone runs the job on its own schedule; the coordinator starts it
  // when a donor is signed in with sharing on and background access, and stops it otherwise.
  if (supportsBackgroundLocationRefresh) {
    try {
      await Workmanager().initialize(locationRefreshCallbackDispatcher);
    } on Object {
      // Without the plugin there is simply no automatic refresh.
    }
  }
  // A donor signed in to the API, past the Terms and any reactivation: when the background jobs and the push run.
  bool donorIsActive() {
    final session = authenticationRepository.session;
    return authenticationRepository.isApiSession &&
        session != null &&
        session.termsAccepted &&
        !session.isDeactivated;
  }

  LocationRefreshCoordinator(
    scheduler: supportsBackgroundLocationRefresh
        ? const WorkmanagerLocationRefreshScheduler()
        : const NoLocationRefreshScheduler(),
    readSharing: apiService.getLocationSharing,
    hasBackgroundAccess: const DevicePositionProvider().hasBackgroundAccess,
  ).follow(authenticationRepository, donorIsActive);
  final demoDonorRepository = DemoDonorRepository(donorDataService);
  final apiDonorRepository = ApiDonorRepository(apiService: apiService);

  // Push notifications (R6.1, B176): the phone's token goes to the server while a donor is signed in. A push tapped opens
  // the notifications list, and one that arrives with the app open refreshes it (Android shows no banner then).
  final push = await startFirebasePush();
  final pushTaps = PushTapInbox();
  PushRegistrationCoordinator(
    messaging: push,
    register: apiService.registerPushToken,
  ).follow(authenticationRepository, donorIsActive);
  push.opened.listen((_) => pushTaps.add());
  push.received.listen((_) => unawaited(apiDonorRepository.refresh()));
  if (await push.launchedBy() != null) pushTaps.add();

  runApp(
    AimaApp(
      authenticationRepository: authenticationRepository,
      demoDonorRepository: demoDonorRepository,
      apiDonorRepository: apiDonorRepository,
      pushTaps: pushTaps,
    ),
  );
}
