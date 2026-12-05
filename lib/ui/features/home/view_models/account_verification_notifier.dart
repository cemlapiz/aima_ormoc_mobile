import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../data/repositories/donor_repository.dart';

/// Contact ownership only; this says nothing about donation eligibility.
enum AccountVerification { verified, readyToVerify }

/// An unavailable contact list must never classify an account as unverified.
enum AccountVerificationFailure { unavailable }

/// Projects the API's contact verification flags into the account header.
final class AccountVerificationNotifier
    extends AsyncNotifier<AccountVerification> {
  AccountVerificationNotifier(this._repository);

  final DonorRepository _repository;

  @override
  Future<AccountVerification> build() async {
    try {
      final contacts = await _repository.loadContacts();
      // Mirrors UserVerification: one verified contact verifies the account.
      return contacts.any((contact) => contact.verified)
          ? AccountVerification.verified
          : AccountVerification.readyToVerify;
    } on Exception {
      throw AccountVerificationFailure.unavailable;
    }
  }

  /// Rechecks on explicit refresh without discarding the confirmed label.
  Future<void> refresh() async {
    if (state.isLoading) return;
    ref.invalidateSelf();
    try {
      await future;
    } on AccountVerificationFailure {
      // AsyncValue retains the last confirmed value alongside the failure.
      return;
    }
  }
}

/// Session identity is stable across tab changes and header remounts.
final accountVerificationProvider = AsyncNotifierProvider.autoDispose
    .family<
      AccountVerificationNotifier,
      AccountVerification,
      (DonorRepository, String)
    >((args) => AccountVerificationNotifier(args.$1), retry: (_, _) => null);
