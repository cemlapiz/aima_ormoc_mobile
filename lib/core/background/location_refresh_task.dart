import 'package:flutter/widgets.dart';
import 'package:workmanager/workmanager.dart';

import '../../data/repositories/session_storage.dart';
import '../../data/services/api_donor_service.dart';
import '../network/api_client.dart';
import '../platform/device_position.dart';
import 'location_refresh_job.dart';
import 'location_refresh_scheduler.dart';

/// The entry point the phone runs for the background location refresh (R2.8, B126b), in its own isolate with no screen.
///
/// It rebuilds what it needs from secure storage (the token and device id), runs one [LocationRefreshJob] and says it
/// succeeded whatever happened, so the phone does not retry a write by itself. A run that ends with nothing more it
/// may do (no sign-in, or sharing is off) cancels the schedule. Nothing is logged or shown.
@pragma('vm:entry-point')
void locationRefreshCallbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    WidgetsFlutterBinding.ensureInitialized();
    try {
      final client = ApiClient();
      final service = ApiDonorService(client: client);

      final job = LocationRefreshJob(
        hasSignIn: () async {
          final token = await sessionSecureStorage.read(
            key: accessTokenStorageKey,
          );
          final deviceId = await sessionSecureStorage.read(
            key: deviceIdStorageKey,
          );
          if (token == null ||
              token.isEmpty ||
              deviceId == null ||
              deviceId.isEmpty) {
            return false;
          }
          client.setToken(token);
          client.setDeviceId(deviceId);
          return true;
        },
        positions: const DevicePositionProvider(),
        report: service.reportLocation,
      );

      final outcome = await job.run();
      if (outcome.stopsTheJob) {
        await const WorkmanagerLocationRefreshScheduler().cancel();
      }
    } on Object {
      // Nothing is said about a failed run; the next one tries again.
    }
    return true;
  });
}
