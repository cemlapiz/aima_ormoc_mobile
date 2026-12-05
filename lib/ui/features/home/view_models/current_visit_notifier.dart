import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../data/repositories/donor_repository.dart';
import 'visit_presentation.dart';

/// An unavailable read never means that the donor has no active visit.
enum CurrentVisitFailure { unavailable }

/// Retains the last confirmed visit while the API is read again.
class CurrentVisitNotifier extends AsyncNotifier<VisitPresentation?> {
  CurrentVisitNotifier(this._repository, this._locale);

  final DonorRepository _repository;
  final String _locale;

  @override
  Future<VisitPresentation?> build() async {
    try {
      final visit = await _repository.loadCurrentVisit();
      return visit == null ? null : VisitPresentation.from(visit, _locale);
    } on Exception {
      throw CurrentVisitFailure.unavailable;
    }
  }

  Future<void> refresh() async {
    if (state.isLoading) return;
    ref.invalidateSelf();
    try {
      await future;
    } on CurrentVisitFailure {
      // The AsyncValue carries the failure and any previous confirmed visit.
      return;
    }
  }
}

final currentVisitProvider = AsyncNotifierProvider.autoDispose
    .family<
      CurrentVisitNotifier,
      VisitPresentation?,
      (DonorRepository, String)
    >((args) => CurrentVisitNotifier(args.$1, args.$2));
