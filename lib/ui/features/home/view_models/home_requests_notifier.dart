import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/request_feed.dart';

/// The presentation boundary for an unavailable Home request feed.
enum HomeRequestsFailure { unavailable }

/// Keeps the last successful feed available while requests are refreshed.
class HomeRequestsNotifier extends AsyncNotifier<RequestFeedPage> {
  HomeRequestsNotifier(this._repository);

  final DonorRepository _repository;

  @override
  Future<RequestFeedPage> build() => _load();

  Future<RequestFeedPage> _load() async {
    try {
      return await _repository.loadBloodRequestFeed();
    } on Exception {
      throw HomeRequestsFailure.unavailable;
    }
  }

  /// Refreshes in place; failed refreshes retain previously loaded requests.
  Future<void> refresh() async {
    if (state.isLoading) return;
    ref.invalidateSelf();
    try {
      await future;
    } on HomeRequestsFailure {
      // Riverpod publishes the failure with the previous data for inline retry.
      // The action's Future completes because the failure is handled by the View.
      return;
    }
  }
}

/// Scopes the feed to the repository supplied by the app's composition root.
final homeRequestsProvider = AsyncNotifierProvider.autoDispose
    .family<HomeRequestsNotifier, RequestFeedPage, DonorRepository>(
      HomeRequestsNotifier.new,
    );
