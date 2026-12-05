import 'app_localizations.dart';

/// Returns the label for a confirmed donor eligibility status.
String? eligibilityStatusLabel(AppLocalizations l10n, String? status) =>
    switch (status) {
      'eligible' || 'first_donation' => l10n.profileEligible,
      'waiting' || 'deferred' || 'age_limit' => l10n.profileNotEligible,
      _ => null,
    };
