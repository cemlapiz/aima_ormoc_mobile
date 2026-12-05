import 'package:dio/dio.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/ormoc_time.dart';
import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/donor_models.dart';
import '../../../core/app_theme.dart';
import '../../../core/top_alert.dart';
import '../../drives/views/drive_details_page.dart';
import '../../requests/views/request_detail_sheet.dart';

/// In-app notification inbox.
///
/// Shows the donor's notices newest first, with category filters, a per-item
/// actions menu, and a swipe that toggles read state. Shared burgundy theme;
/// supports light and dark modes.
class NotificationsView extends StatefulWidget {
  const NotificationsView({
    super.key,
    required this.repository,
    required this.donorBloodType,
    this.isDarkMode = false,
  });

  final DonorRepository repository;
  final String donorBloodType;
  final bool isDarkMode;

  @override
  State<NotificationsView> createState() => _NotificationsViewState();
}

class _NotificationsViewState extends State<NotificationsView> {
  NotificationCategory? _selectedCategory;

  Future<void> _refresh() async {
    await widget.repository.refresh();
    if (mounted) setState(() {});
  }

  void _toggleRead(DonorNotificationItem notification) {
    if (notification.isRead) {
      widget.repository.markNotificationAsUnread(notification.id);
    } else {
      widget.repository.markNotificationAsRead(notification.id);
    }
    setState(() {});
  }

  Future<void> _handleNotificationTap(DonorNotificationItem notif) async {
    widget.repository.markNotificationAsRead(notif.id);
    setState(() {});

    final ref = notif.targetReference;
    if (ref == null) return;

    if (ref.startsWith('REQ') || (widget.repository.isLive && _isUuid(ref))) {
      try {
        DonorBloodRequest? request;
        if (widget.repository.isLive) {
          request = await widget.repository.findBloodRequest(ref);
        } else {
          for (final item in widget.repository.getBloodRequests()) {
            if (item.reference == ref) {
              request = item;
              break;
            }
          }
        }
        if (!mounted) return;
        if (request != null) {
          RequestDetailSheet.show(
            context,
            request: request,
            repository: widget.repository,
            donorBloodType: widget.donorBloodType,
          );
        }
      } on DioException {
        if (mounted) {
          TopAlert.show(
            context,
            widget.repository.syncError ??
                'Unable to open this request. Please try again.',
          );
        }
      }
    } else if (ref.startsWith('DRV') ||
        (widget.repository.isLive && int.tryParse(ref) != null)) {
      final matches = widget.repository
          .getBloodDrives()
          .where((drive) => drive.id == ref)
          .toList();
      if (matches.isNotEmpty && mounted) {
        DriveDetailsPage.show(
          context,
          drive: matches.first,
          repository: widget.repository,
        );
      }
    }
  }

  bool _isUuid(String value) => RegExp(
    r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[1-8][0-9a-fA-F]{3}-[89abAB][0-9a-fA-F]{3}-[0-9a-fA-F]{12}$',
  ).hasMatch(value);

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final all = widget.repository.getNotifications();
    final unreadCount = all.where((n) => !n.isRead).length;
    final selected = _selectedCategory;
    final notifications = selected == null
        ? all
        : all.where((n) => n.category == selected).toList();
    final isDark =
        widget.isDarkMode || Theme.of(context).brightness == Brightness.dark;
    final error = widget.repository.syncError;

    return Scaffold(
      backgroundColor: theme.colorScheme.surfaceContainerLowest,
      appBar: M3EAppBar.top(
        backgroundColor: theme.colorScheme.surfaceContainerLowest,
        leading: M3EIconButton(
          variant: M3EIconButtonVariant.standard,
          semanticLabel: MaterialLocalizations.of(context).backButtonTooltip,
          icon: Icon(Icons.adaptive.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Notifications',
          style: theme.typography.emphasized.titleLarge,
        ),
        actions: [
          if (unreadCount > 0)
            M3EButton(
              onPressed: () {
                widget.repository.markAllNotificationsAsRead();
                setState(() {});
              },
              style: M3EButtonStyle.text,
              child: const Text('Mark all read'),
            ),
          const Gap(8),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: M3ERefreshIndicator(
              semanticsLabel: 'Refresh notifications',
              onRefresh: _refresh,
              child: ListView(
                padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 24),
                children: [
                  _NotificationFilters(
                    unreadCount: unreadCount,
                    selected: _selectedCategory,
                    onSelected: (category) =>
                        setState(() => _selectedCategory = category),
                  ),
                  const Gap(12),
                  if (error != null)
                    _SyncErrorBanner(message: error, onRetry: _refresh),
                  if (notifications.isEmpty)
                    _NotificationsEmptyState(
                      isFiltered: _selectedCategory != null,
                      isDarkMode: isDark,
                      onClearFilter: () =>
                          setState(() => _selectedCategory = null),
                    )
                  else
                    for (final notification in notifications)
                      Dismissible(
                        key: ValueKey(notification.id),
                        direction: DismissDirection.endToStart,
                        confirmDismiss: (_) async {
                          _toggleRead(notification);
                          return false;
                        },
                        background: _SwipeBackground(
                          label: notification.isRead
                              ? 'Mark unread'
                              : 'Mark read',
                          isDarkMode: isDark,
                        ),
                        child: _NotificationRow(
                          notification: notification,
                          isDarkMode: isDark,
                          onTap: () => _handleNotificationTap(notification),
                          onToggleRead: () => _toggleRead(notification),
                        ),
                      ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NotificationFilters extends StatelessWidget {
  const _NotificationFilters({
    required this.unreadCount,
    required this.selected,
    required this.onSelected,
  });

  final int unreadCount;
  final NotificationCategory? selected;
  final ValueChanged<NotificationCategory?> onSelected;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Row(
      children: [
        _FilterChip(
          label: 'All ($unreadCount new)',
          isSelected: selected == null,
          onTap: () => onSelected(null),
        ),
        const Gap(8),
        _FilterChip(
          label: 'Matches',
          isSelected: selected == NotificationCategory.match,
          onTap: () => onSelected(NotificationCategory.match),
        ),
        const Gap(8),
        _FilterChip(
          label: 'Drives',
          isSelected: selected == NotificationCategory.drive,
          onTap: () => onSelected(NotificationCategory.drive),
        ),
        const Gap(8),
        _FilterChip(
          label: 'Eligibility',
          isSelected: selected == NotificationCategory.eligibility,
          onTap: () => onSelected(NotificationCategory.eligibility),
        ),
        const Gap(8),
        _FilterChip(
          label: 'Security',
          isSelected: selected == NotificationCategory.security,
          onTap: () => onSelected(NotificationCategory.security),
        ),
      ],
    ),
  );
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => M3EChip(
    label: label,
    type: M3EChipType.filter,
    selected: isSelected,
    onPressed: onTap,
  );
}

/// Time label: a clock time today, a day count within the week, then a date.
String _formatNotificationTime(DateTime createdAt) {
  // On Ormoc's clock, whatever zone the phone is set to (B141).
  final now = ormocClock(DateTime.now());
  final local = ormocClock(createdAt);
  final today = DateTime(now.year, now.month, now.day);
  final days = today
      .difference(DateTime(local.year, local.month, local.day))
      .inDays;
  if (days <= 0) return DateFormat('h:mm a').format(local);
  if (days <= 6) return '${days}d';
  return DateFormat('MMM d yyyy').format(local);
}

class _NotificationRow extends StatelessWidget {
  const _NotificationRow({
    required this.notification,
    required this.isDarkMode,
    required this.onTap,
    required this.onToggleRead,
  });

  final DonorNotificationItem notification;
  final bool isDarkMode;
  final VoidCallback onTap;
  final VoidCallback onToggleRead;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final (icon, iconColor) = switch (notification.category) {
      NotificationCategory.match => (
        Symbols.bloodtype_rounded,
        AppColors.primaryRed,
      ),
      NotificationCategory.drive => (
        Symbols.event_rounded,
        const Color(0xFF2563EB),
      ),
      NotificationCategory.eligibility => (
        Symbols.calendar_month_rounded,
        const Color(0xFF0D9488),
      ),
      NotificationCategory.security => (
        Symbols.shield_rounded,
        const Color(0xFFD97706),
      ),
    };

    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 4),
      child: M3ECard(
        onPressed: onTap,
        variant: M3ECardVariant.filled,
        elevation: 0,
        color: notification.isRead
            ? theme.colorScheme.surface
            : theme.colorScheme.surfaceContainerLow,
        semanticLabel: '${notification.title}, ${notification.body}',
        padding: const EdgeInsetsDirectional.fromSTEB(12, 10, 8, 10),
        child: Row(
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: isDarkMode ? 0.2 : 0.1),
                shape: BoxShape.circle,
              ),
              child: SizedBox.square(
                dimension: 40,
                child: ExcludeSemantics(
                  child: Icon(icon, color: iconColor, size: 20),
                ),
              ),
            ),
            const Gap(12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    notification.title,
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.fade,
                    style: theme.typography.emphasized.labelLarge,
                  ),
                  const Gap(2),
                  Text(
                    notification.body,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium,
                  ),
                  const Gap(4),
                  Text(
                    _formatNotificationTime(notification.createdAt),
                    style: theme.textTheme.labelSmall,
                  ),
                ],
              ),
            ),
            const Gap(8),
            if (!notification.isRead)
              Semantics(
                label: 'Unread',
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.primaryRed,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            _NotificationActionsMenu(
              isRead: notification.isRead,
              hasTarget: notification.targetReference != null,
              onToggleRead: onToggleRead,
              onViewDetails: onTap,
            ),
          ],
        ),
      ),
    );
  }
}

class _NotificationActionsMenu extends StatelessWidget {
  const _NotificationActionsMenu({
    required this.isRead,
    required this.hasTarget,
    required this.onToggleRead,
    required this.onViewDetails,
  });

  final bool isRead;
  final bool hasTarget;
  final VoidCallback onToggleRead;
  final VoidCallback onViewDetails;

  @override
  Widget build(BuildContext context) {
    final entries = <M3EMenuEntry>[
      M3EMenuEntry(
        label: isRead ? 'Mark as unread' : 'Mark as read',
        leading: Icon(
          isRead ? Symbols.markunread_rounded : Symbols.done_rounded,
        ),
        onPressed: onToggleRead,
      ),
      if (hasTarget)
        M3EMenuEntry(
          label: 'View details',
          leading: const Icon(Symbols.open_in_new_rounded),
          onPressed: onViewDetails,
        ),
    ];

    return M3EMenu.entries(
      position: M3EMenuAnchorPosition.bottomEnd,
      entries: entries,
      anchorBuilder: (context, open) => M3EIconButton(
        variant: M3EIconButtonVariant.standard,
        semanticLabel: 'Notification actions',
        icon: const Icon(Symbols.more_vert_rounded),
        onPressed: open,
      ),
    );
  }
}

class _SwipeBackground extends StatelessWidget {
  const _SwipeBackground({required this.label, required this.isDarkMode});

  final String label;
  final bool isDarkMode;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final foreground = AppColors.getColorScheme(isDark: isDarkMode).onPrimary;
    return ExcludeSemantics(
      child: Container(
        color: AppColors.primaryRed,
        alignment: AlignmentDirectional.centerEnd,
        padding: const EdgeInsetsDirectional.only(end: 20),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: theme.typography.emphasized.labelMedium.copyWith(
                color: foreground,
              ),
            ),
            const Gap(8),
            Icon(Symbols.mark_email_unread_rounded, color: foreground),
          ],
        ),
      ),
    );
  }
}

class _SyncErrorBanner extends StatelessWidget {
  const _SyncErrorBanner({required this.message, required this.onRetry});

  final String message;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 12),
      child: M3ECard(
        child: Row(
          children: [
            Expanded(child: Text(message, style: theme.textTheme.bodyMedium)),
            M3EButton(
              onPressed: onRetry,
              style: M3EButtonStyle.text,
              size: M3EButtonSize.xs,
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}

class _NotificationsEmptyState extends StatelessWidget {
  const _NotificationsEmptyState({
    required this.isFiltered,
    required this.isDarkMode,
    required this.onClearFilter,
  });

  final bool isFiltered;
  final bool isDarkMode;
  final VoidCallback onClearFilter;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    return M3ECard(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          ExcludeSemantics(
            child: Icon(
              Symbols.notifications_none_rounded,
              size: 48,
              color: AppColors.textSecondary(isDarkMode),
            ),
          ),
          const Gap(12),
          Text(
            isFiltered
                ? 'No notifications in this category'
                : 'No notifications yet',
            style: theme.typography.emphasized.titleMedium.copyWith(
              color: AppColors.text(isDarkMode),
            ),
          ),
          const Gap(6),
          Text(
            isFiltered
                ? 'Try another category or clear the filter.'
                : 'New blood matches and donation alerts will appear here.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary(isDarkMode),
            ),
          ),
          if (isFiltered) ...[
            const Gap(12),
            M3EButton(
              onPressed: onClearFilter,
              style: M3EButtonStyle.text,
              child: const Text('Clear filter'),
            ),
          ],
        ],
      ),
    );
  }
}
