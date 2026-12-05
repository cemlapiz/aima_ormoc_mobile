import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../data/repositories/donor_repository.dart';

/// Reads the recorded deferral type when a deferred donor opens Home.
final homeDeferralTypeProvider = FutureProvider.autoDispose
    .family<String?, DonorRepository>((ref, repository) async {
      final details = await repository.loadEligibility();
      return details.status == 'deferred' && !details.deferralEnded
          ? details.deferralStatus
          : null;
    });
