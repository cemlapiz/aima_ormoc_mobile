import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/donor_models.dart';

/// Identifies one fresh detail read within the sheet's presentation scope.
typedef RequestDetailArgs = ({DonorRepository repository, String reference});

/// Recoverable detail failures mapped to localized feedback by the sheet.
enum RequestDetailsFailure { unavailable, invalid }

/// Loads details after the sheet opens; its state ends when the sheet closes.
class RequestDetailNotifier extends AsyncNotifier<DonorBloodRequest?> {
  RequestDetailNotifier(this._args);

  final RequestDetailArgs _args;

  @override
  Future<DonorBloodRequest?> build() async {
    try {
      return await _args.repository.findBloodRequest(_args.reference);
    } on DioException catch (error) {
      if (error.response?.statusCode == 404) return null;
      throw RequestDetailsFailure.unavailable;
    } on FormatException {
      throw RequestDetailsFailure.invalid;
    }
  }

  /// Retries on user intent while retaining the HTTP client's retry policy.
  void retry() => ref.invalidateSelf();
}

/// Auto-disposal prevents a late response from updating a dismissed sheet.
final requestDetailProvider = AsyncNotifierProvider.autoDispose
    .family<RequestDetailNotifier, DonorBloodRequest?, RequestDetailArgs>(
      RequestDetailNotifier.new,
      retry: (_, _) => null,
    );
