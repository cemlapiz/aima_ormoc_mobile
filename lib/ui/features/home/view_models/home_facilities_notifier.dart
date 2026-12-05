import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/donor_models.dart';

/// The directory status and its last successful result.
typedef HomeFacilitiesState = ({
  DirectoryStatus status,
  List<BloodFacility> facilities,
});

/// Publishes repository snapshots without losing content during refresh.
class HomeFacilitiesNotifier extends Notifier<HomeFacilitiesState> {
  HomeFacilitiesNotifier(this._repository);

  final DonorRepository _repository;

  @override
  HomeFacilitiesState build() {
    _repository.addListener(_synchronize);
    ref.onDispose(() => _repository.removeListener(_synchronize));
    return _snapshot();
  }

  HomeFacilitiesState _snapshot() => (
    status: _repository.facilitiesStatus,
    facilities: _repository.getFacilities(),
  );

  void _synchronize() => state = _snapshot();

  /// Resolves the latest facility at tap time, including after a refresh.
  BloodFacility? find(String id) =>
      _repository.getFacilities().where((item) => item.id == id).firstOrNull;

  /// Joins name-only request summaries to the directory's stable API identity.
  String? idForName(String name) =>
      state.facilities.where((item) => item.name == name).firstOrNull?.id;

  Future<void> refresh() => _repository.refresh();
}

final homeFacilitiesProvider = NotifierProvider.autoDispose
    .family<HomeFacilitiesNotifier, HomeFacilitiesState, DonorRepository>(
      HomeFacilitiesNotifier.new,
    );
