import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/donor_repository.dart';
import '../../../../l10n/app_localizations.dart';
import '../view_models/account_verification_notifier.dart';

/// Owns verification for the donor shell, independent of header visibility.
final class AccountVerificationScope extends StatelessWidget {
  const AccountVerificationScope({
    super.key,
    required this.repository,
    required this.donorId,
    required this.refresh,
    required this.child,
  });

  final DonorRepository repository;
  final String donorId;
  final ValueListenable<int> refresh;
  final Widget child;

  @override
  Widget build(BuildContext context) => ProviderScope(
    key: ValueKey((repository, donorId)),
    child: _VerificationSession(
      repository: repository,
      donorId: donorId,
      refresh: refresh,
      child: child,
    ),
  );
}

final class _VerificationSession extends ConsumerStatefulWidget {
  const _VerificationSession({
    required this.repository,
    required this.donorId,
    required this.refresh,
    required this.child,
  });

  final DonorRepository repository;
  final String donorId;
  final ValueListenable<int> refresh;
  final Widget child;

  @override
  ConsumerState<_VerificationSession> createState() =>
      _VerificationSessionState();
}

final class _VerificationSessionState
    extends ConsumerState<_VerificationSession> {
  @override
  void initState() {
    super.initState();
    widget.refresh.addListener(_refresh);
  }

  @override
  void didUpdateWidget(covariant _VerificationSession oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.refresh != widget.refresh) {
      oldWidget.refresh.removeListener(_refresh);
      widget.refresh.addListener(_refresh);
    }
  }

  @override
  void dispose() {
    widget.refresh.removeListener(_refresh);
    super.dispose();
  }

  void _refresh() => unawaited(
    ref
        .read(
          accountVerificationProvider((widget.repository, widget.donorId))
              .notifier,
        )
        .refresh(),
  );

  @override
  Widget build(BuildContext context) {
    // The shell owns the subscription even when the header is offscreen.
    ref.watch(accountVerificationProvider((widget.repository, widget.donorId)));
    return widget.child;
  }
}

/// Shows a verified badge on the greeting when the account has a verified contact.
final class HomeAccountStatus extends ConsumerWidget {
  const HomeAccountStatus({
    super.key,
    required this.repository,
    required this.donorId,
  });

  final DonorRepository repository;
  final String donorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(
      accountVerificationProvider((repository, donorId)),
    );
    final isVerified = status.maybeWhen(
      data: (verification) => verification == AccountVerification.verified,
      orElse: () => false,
    );
    if (!isVerified) return const SizedBox.shrink();

    return Icon(
      Symbols.verified_rounded,
      size: 16,
      fill: 1,
      semanticLabel: AppLocalizations.of(context)!.homeAccountVerified,
      color: M3ETheme.of(context).colorScheme.tertiaryContainer,
    );
  }
}
