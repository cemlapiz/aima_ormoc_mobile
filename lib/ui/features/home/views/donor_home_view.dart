import 'dart:async';

import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/push/push_tap_inbox.dart';
import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/donor_session.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/app_theme.dart';
import '../../drives/views/drives_view.dart';
import '../../notifications/views/notifications_view.dart';
import '../../profile/views/profile_view.dart';
import '../../requests/view_models/requests_mode.dart';
import '../../requests/views/requests_view.dart';
import 'donor_id_page.dart';
import 'home_account_menu.dart';
import 'home_account_status.dart';
import 'home_tab_view.dart';

import 'package:material_symbols_icons/symbols.dart';

/// Main navigation shell for authenticated Donor Users.
/// Manages tab navigation between Home, Requests, Drives, and Profile.
class DonorHomeView extends StatefulWidget {
  const DonorHomeView({
    super.key,
    required this.session,
    required this.repository,
    required this.onSignOut,
    required this.onDeactivate,
    required this.onStopUsingData,
    required this.isDarkMode,
    required this.onToggleTheme,
    this.pushTaps,
  });

  /// A tap on a push opens the notifications list (R6.1, B176); null where there is no push.
  final PushTapInbox? pushTaps;

  final DonorSession session;
  final DonorRepository repository;
  final VoidCallback onSignOut;
  final Future<String?> Function(String password) onDeactivate;
  final Future<String?> Function(String password) onStopUsingData;
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  @override
  State<DonorHomeView> createState() => _DonorHomeViewState();
}

class _DonorHomeViewState extends State<DonorHomeView> {
  int _selectedIndex = 0;

  /// Bumped each time the Home tab is opened, so the visit in progress is read again (R4.3).
  final _homeOpened = ValueNotifier<int>(0);
  final _accountVerificationRefresh = ValueNotifier<int>(0);
  final _requestSearchController = M3ESearchController();
  final _allRequestSearchController = M3ESearchController();
  final _driveSearchController = M3ESearchController();
  final _tabScrollControllers = List.generate(4, (_) => ScrollController());
  final _navigationController = M3ENavigationBarController();
  final _requestsMode = ValueNotifier(RequestsMode.forYou);

  void _selectTab(int index) {
    _navigationController.show();
    setState(() => _selectedIndex = index);
    if (index == 0) _homeOpened.value++;
  }

  @override
  void initState() {
    super.initState();
    unawaited(widget.repository.refresh());
    widget.pushTaps?.addListener(_openFromPush);
    // A tap that opened the app from closed arrived before this screen did.
    WidgetsBinding.instance.addPostFrameCallback((_) => _openFromPush());
  }

  @override
  void didUpdateWidget(covariant DonorHomeView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.repository != widget.repository ||
        oldWidget.session.donorId != widget.session.donorId) {
      unawaited(widget.repository.refresh());
    }
    if (oldWidget.pushTaps != widget.pushTaps) {
      oldWidget.pushTaps?.removeListener(_openFromPush);
      widget.pushTaps?.addListener(_openFromPush);
    }
  }

  @override
  void dispose() {
    widget.pushTaps?.removeListener(_openFromPush);
    _homeOpened.dispose();
    _accountVerificationRefresh.dispose();
    _requestSearchController.dispose();
    _allRequestSearchController.dispose();
    _driveSearchController.dispose();
    _navigationController.dispose();
    _requestsMode.dispose();
    for (final controller in _tabScrollControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  bool _notificationsOpen = false;

  /// R6.1, B176: a push was tapped. The list is read again (the push says nothing of what the notice is) and opened,
  /// unless it is already open.
  void _openFromPush() {
    if (!mounted || widget.pushTaps?.take() != true) return;
    unawaited(widget.repository.refresh());
    if (!_notificationsOpen) _openNotifications();
  }

  static const _titles = [
    'Aima Ormoc',
    'Requests',
    'Blood Drives',
    'Donor Profile',
  ];

  String _getInitials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name.substring(0, 1).toUpperCase() : 'D';
  }

  String _getGreeting(String firstName) {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good morning, $firstName';
    } else if (hour < 18) {
      return 'Good afternoon, $firstName';
    } else {
      return 'Good evening, $firstName';
    }
  }

  void _openNotifications() {
    _notificationsOpen = true;
    Navigator.of(context)
        .push<void>(
          MaterialPageRoute(
            builder: (context) => NotificationsView(
              repository: widget.repository,
              donorBloodType: widget.session.bloodType,
              isDarkMode: widget.isDarkMode,
            ),
          ),
        )
        .then((_) {
          _notificationsOpen = false;
          if (mounted) setState(() {});
        });
  }

  void _openDonorId() {
    DonorIdPage.show(context, session: widget.session);
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, int unreadNotifs) {
    final isDark = widget.isDarkMode;
    final theme = M3ETheme.of(context);

    if (_selectedIndex == 1) {
      return M3EAppBar.top(
        automaticallyImplyLeading: false,
        title: Text(_titles[_selectedIndex], style: theme.textTheme.titleLarge),
        backgroundColor: theme.colorScheme.surfaceContainerLowest,
        actions: _buildAppBarActions(isDark, unreadNotifs),
      );
    }

    if (_selectedIndex == 0) {
      final headerColors = HomeHeaderColors.of(context);
      return M3EAppBar.top(
        safeArea: widget.repository.syncError == null,
        backgroundColor: Colors.transparent,
        foregroundColor: headerColors.foreground,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Flexible(
                  child: _FadeOverflowText(
                    text: _getGreeting(widget.session.firstName),
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: headerColors.lightForeground,
                    ),
                    color: headerColors.lightForeground,
                  ),
                ),
                const SizedBox(width: 4),
                HomeAccountStatus(
                  repository: widget.repository,
                  donorId: widget.session.donorId,
                ),
              ],
            ),
          ],
        ),
        actions: _buildAppBarActions(
          isDark,
          unreadNotifs,
          homeForeground: headerColors.foreground,
        ),
      );
    }

    return M3EAppBar.top(
      backgroundColor: theme.colorScheme.surfaceContainerLowest,
      title: Text(_titles[_selectedIndex], style: theme.textTheme.titleLarge),
      actions: _buildAppBarActions(isDark, unreadNotifs),
    );
  }

  List<Widget> _buildAppBarActions(
    bool isDark,
    int unreadNotifs, {
    Color? homeForeground,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final searchHint = _selectedIndex == 1
        ? l10n.requestsSearchHint
        : l10n.drivesSearchHint;
    return [
      if (_selectedIndex == 1 || _selectedIndex == 2)
        M3EIconButton(
          tooltip: searchHint,
          semanticLabel: searchHint,
          onPressed: () {
            final controller = _selectedIndex == 1
                ? (_requestsMode.value == RequestsMode.all
                      ? _allRequestSearchController
                      : _requestSearchController)
                : _driveSearchController;
            if (controller.isAttached) controller.openView();
          },
          variant: M3EIconButtonVariant.standard,
          icon: const Icon(Symbols.search_rounded),
        ),
      if (_selectedIndex == 3)
        M3EIconButton(
          tooltip: isDark ? 'Switch to light theme' : 'Switch to dark theme',
          onPressed: widget.onToggleTheme,
          variant: M3EIconButtonVariant.standard,
          icon: Icon(
            isDark ? Symbols.light_mode_rounded : Symbols.dark_mode_rounded,
          ),
        ),
      if (_selectedIndex == 3)
        M3EIconButton(
          tooltip: l10n.profileQrTooltip,
          semanticLabel: l10n.profileQrTooltip,
          onPressed: _openDonorId,
          variant: M3EIconButtonVariant.standard,
          icon: const Icon(Symbols.qr_code_2_rounded),
        ),
      if (_selectedIndex == 0)
        M3EIconButton(
          tooltip: 'Notifications',
          semanticLabel: unreadNotifs == 0
              ? 'Notifications'
              : '$unreadNotifs unread notifications',
          onPressed: _openNotifications,
          variant: _selectedIndex == 0
              ? M3EIconButtonVariant.standard
              : M3EIconButtonVariant.tonal,
          badgeValue: unreadNotifs == 0
              ? null
              : unreadNotifs > 99
              ? '99+'
              : unreadNotifs,
          icon: Icon(Symbols.notifications_none_rounded, color: homeForeground),
        ),
      if (_selectedIndex == 0)
        HomeAccountMenu(
          initials: _getInitials(widget.session.displayName),
          isDarkMode: isDark,
          onOpenProfile: () => _selectTab(3),
          onOpenQrCode: _openDonorId,
          onToggleTheme: widget.onToggleTheme,
          onSignOut: widget.onSignOut,
        ),
      const SizedBox(width: 8),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return AccountVerificationScope(
      repository: widget.repository,
      donorId: widget.session.donorId,
      refresh: _accountVerificationRefresh,
      child: AnimatedBuilder(
        animation: widget.repository,
        builder: (context, _) {
          final theme = M3ETheme.of(context);
          final unreadNotifs = widget.repository
              .getNotifications()
              .where((n) => !n.isRead)
              .length;

          return Scaffold(
            backgroundColor: theme.colorScheme.surfaceContainerLowest,
            appBar: _selectedIndex == 0
                ? null
                : _buildAppBar(context, unreadNotifs),
            body: Column(
              children: [
                if (widget.repository.syncError case final syncError?)
                  Material(
                    color: theme.colorScheme.errorContainer,
                    child: SafeArea(
                      top: _selectedIndex == 0,
                      bottom: false,
                      child: Padding(
                        padding: EdgeInsetsDirectional.symmetric(
                          horizontal: theme.spacing.lg,
                          vertical: theme.spacing.sm,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Semantics(
                                liveRegion: true,
                                child: Text(
                                  syncError,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: theme.colorScheme.onErrorContainer,
                                  ),
                                ),
                              ),
                            ),
                            M3EButton.text(
                              onPressed: widget.repository.refresh,
                              child: Text(AppLocalizations.of(context)!.retry),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                Expanded(
                  child: IndexedStack(
                    index: _selectedIndex,
                    children: [
                      HomeTabView(
                        isVisible: _selectedIndex == 0,
                        scrollController: _tabScrollControllers[0],
                        header: _selectedIndex == 0
                            ? Builder(
                                builder: (context) =>
                                    _buildAppBar(context, unreadNotifs),
                              )
                            : const SizedBox.shrink(),
                        session: widget.session,
                        repository: widget.repository,
                        onNavigateTab: _selectTab,
                        onViewAllRequests: () {
                          _requestsMode.value = RequestsMode.all;
                          _selectTab(1);
                        },
                        visitRefresh: _homeOpened,
                        onRefreshAccountVerification: () =>
                            _accountVerificationRefresh.value++,
                        isDarkMode: widget.isDarkMode,
                      ),
                      RequestsView(
                        scrollController: _tabScrollControllers[1],
                        repository: widget.repository,
                        isDarkMode: widget.isDarkMode,
                        donorBloodType: widget.session.bloodType,
                        searchController: _requestSearchController,
                        allSearchController: _allRequestSearchController,
                        modeNotifier: _requestsMode,
                      ),
                      DrivesView(
                        scrollController: _tabScrollControllers[2],
                        repository: widget.repository,
                        searchController: _driveSearchController,
                      ),
                      ProfileView(
                        scrollController: _tabScrollControllers[3],
                        session: widget.session,
                        repository: widget.repository,
                        onSignOut: widget.onSignOut,
                        onToggleTheme: widget.onToggleTheme,
                        onDeactivate: widget.onDeactivate,
                        onStopUsingData: widget.onStopUsingData,
                        onNavigateTab: _selectTab,
                        isDarkMode: widget.isDarkMode,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            bottomNavigationBar: M3ENavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: _selectTab,
              autoLayout: false,
              layout: M3ENavBarLayout.compact,
              labelBehavior: M3ENavBarLabelBehavior.alwaysShow,
              iconBehavior: M3ENavBarIconBehavior.alwaysShow,
              size: M3ENavBarSize.medium,
              shapeFamily: M3ENavBarShapeFamily.square,
              density: M3ENavBarDensity.regular,
              indicatorStyle: M3ENavBarIndicatorStyle.pill,
              controller: _navigationController,
              hideOnScroll:
                  !MediaQuery.disableAnimationsOf(context) &&
                  !View.of(context)
                      .platformDispatcher
                      .accessibilityFeatures
                      .reduceMotion,
              scrollController: _tabScrollControllers[_selectedIndex],
              destinations: const [
                M3ENavigationBarDestination(
                  icon: Icon(Symbols.home_rounded),
                  selectedIcon: Icon(Symbols.home_rounded),
                  label: 'Home',
                ),
                M3ENavigationBarDestination(
                  icon: Icon(Symbols.bloodtype_rounded),
                  selectedIcon: Icon(Symbols.bloodtype_rounded),
                  label: 'Requests',
                ),
                M3ENavigationBarDestination(
                  icon: Icon(Symbols.event_rounded),
                  selectedIcon: Icon(Symbols.event_rounded),
                  label: 'Drives',
                ),
                M3ENavigationBarDestination(
                  icon: Icon(Symbols.person_rounded),
                  selectedIcon: Icon(Symbols.person_rounded),
                  label: 'Profile',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Single-line text that fades at the overflowing end instead of truncating.
final class _FadeOverflowText extends StatelessWidget {
  const _FadeOverflowText({
    required this.text,
    required this.style,
    required this.color,
  });

  final String text;
  final TextStyle? style;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final child = Text(
      text,
      style: style,
      maxLines: 1,
      overflow: TextOverflow.clip,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final painter = TextPainter(
          text: TextSpan(text: text, style: style),
          maxLines: 1,
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
        )..layout(maxWidth: constraints.maxWidth);
        if (!painter.didExceedMaxLines) return child;

        final isRtl = Directionality.of(context) == TextDirection.rtl;
        return ShaderMask(
          shaderCallback: (bounds) => LinearGradient(
            begin: isRtl ? Alignment.centerLeft : Alignment.centerRight,
            end: isRtl ? Alignment.centerRight : Alignment.centerLeft,
            colors: [color.withValues(alpha: 0), color, color],
            stops: const [0, 0.15, 1],
          ).createShader(bounds),
          blendMode: BlendMode.srcIn,
          child: child,
        );
      },
    );
  }
}
