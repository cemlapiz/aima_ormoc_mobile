import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/network/api_errors.dart';
import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/donor_contact.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/app_theme.dart';
import 'add_contact_page.dart';
import 'settings_page.dart';

/// Lets donors manage delivery and remove contacts the server allows them to remove (R1.11, R6.1).
class ContactsView extends StatefulWidget {
  const ContactsView({super.key, required this.repository});

  final DonorRepository repository;

  @override
  State<ContactsView> createState() => _ContactsViewState();
}

class _ContactsViewState extends State<ContactsView> {
  late Future<List<DonorContact>> _contacts;
  int? _removingId;
  int? _deliveryId;

  @override
  void initState() {
    super.initState();
    _contacts = widget.repository.loadContacts();
  }

  void _reload() {
    setState(() => _contacts = widget.repository.loadContacts());
  }

  /// R6.1-EX3: reminders and updates to this contact on or off. Security notices still arrive.
  Future<void> _setDelivery(DonorContact contact, bool notify) async {
    final l10n = AppLocalizations.of(context)!;
    final before = _contacts;
    Future<List<DonorContact>>? updatedContacts;
    setState(() => _deliveryId = contact.id);
    try {
      final updated = await widget.repository.setContactDelivery(
        contact.id,
        notify: notify,
      );
      if (!mounted) return;
      if (identical(before, _contacts) && _removingId == null) {
        updatedContacts = before.then(
          (contacts) => [
            for (final item in contacts) item.id == updated.id ? updated : item,
          ],
        );
      }
      SettingsPage.showFeedback(
        context,
        notify
            ? l10n.settingsDeliveryOn(contact.contact)
            : l10n.settingsDeliveryOff(contact.contact),
      );
    } on ApiActionException catch (error) {
      if (!mounted) return;
      SettingsPage.showFeedback(context, error.message);
    } catch (_) {
      if (!mounted) return;
      SettingsPage.showFeedback(context, l10n.settingsChoiceSaveFailed);
    }
    if (!mounted) return;
    setState(() {
      _deliveryId = null;
      _contacts = updatedContacts ?? widget.repository.loadContacts();
    });
  }

  /// R1.23: the page that sends a code to a new contact, or to one of the donor's own that is not verified, and takes it.
  Future<void> _openAdd([DonorContact? verifying]) async {
    final added = await Navigator.of(context).push<DonorContact>(
      MaterialPageRoute<DonorContact>(
        builder: (_) => AddContactPage(
          repository: widget.repository,
          verifying: verifying,
        ),
      ),
    );
    if (added == null || !mounted) return;
    SettingsPage.showFeedback(
      context,
      AppLocalizations.of(context)!.settingsContactAdded(added.contact),
    );
    _reload();
  }

  Future<void> _confirmRemove(DonorContact contact) async {
    final confirmed = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        builder: (_) => _RemoveContactPage(contact: contact.contact),
      ),
    );
    if (confirmed != true || !mounted) return;

    final l10n = AppLocalizations.of(context)!;
    setState(() => _removingId = contact.id);
    try {
      await widget.repository.removeContact(contact.id);
      if (!mounted) return;
      SettingsPage.showFeedback(context, l10n.settingsContactRemoved);
    } on ApiActionException catch (error) {
      if (!mounted) return;
      SettingsPage.showFeedback(context, error.message);
    } catch (_) {
      if (!mounted) return;
      SettingsPage.showFeedback(context, l10n.settingsContactRemoveFailed);
    }
    if (!mounted) return;
    setState(() {
      _removingId = null;
      _contacts = widget.repository.loadContacts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final theme = M3ETheme.of(context);

    return SettingsPage(
      title: l10n.settingsContacts,
      subtitle: l10n.settingsContactsSubtitle,
      body: FutureBuilder<List<DonorContact>>(
        future: _contacts,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: M3ELoadingIndicator(size: 32));
          }
          if (snapshot.hasError || !snapshot.hasData) {
            return Center(
              child: Padding(
                padding: const EdgeInsetsDirectional.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l10n.settingsContactsLoadFailed,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary(isDark),
                      ),
                    ),
                    const SizedBox(height: 16),
                    M3EButton(
                      onPressed: _reload,
                      style: M3EButtonStyle.outlined,
                      child: Text(l10n.settingsRetry),
                    ),
                  ],
                ),
              ),
            );
          }
          final contacts = snapshot.data!;
          return ListView(
            padding: const EdgeInsetsDirectional.all(16),
            children: [
              if (contacts.isEmpty) ...[
                Text(l10n.settingsNoContacts),
                const SizedBox(height: 8),
              ],
              for (final contact in contacts) _row(contact, isDark),
              Padding(
                padding: const EdgeInsetsDirectional.only(bottom: 16),
                child: M3EButton(
                  onPressed: _removingId != null || _deliveryId != null
                      ? null
                      : _openAdd,
                  style: M3EButtonStyle.outlined,
                  child: Text(l10n.settingsAddContact),
                ),
              ),
              if (contacts.every((contact) => contact.canRemove))
                Text(
                  l10n.settingsContactsDescription,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary(isDark),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _row(DonorContact contact, bool isDark) {
    final l10n = AppLocalizations.of(context)!;
    final theme = M3ETheme.of(context);
    final removing = _removingId == contact.id;
    final isBusy = _removingId != null || _deliveryId != null;
    final deliveryLabel = contact.isEmail
        ? l10n.settingsEmailDelivery
        : l10n.settingsSmsDelivery;
    final statusColor = contact.verified
        ? (isDark ? Colors.green.shade300 : Colors.green.shade700)
        : AppColors.textSecondary(isDark);

    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: 12),
      child: M3ECard(
        variant: M3ECardVariant.filled,
        color: theme.colorScheme.surface,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  contact.verified
                      ? Symbols.check_circle_rounded
                      : Symbols.circle_rounded,
                  fill: 1,
                  color: statusColor,
                  semanticLabel: contact.verified
                      ? l10n.settingsContactVerified
                      : l10n.settingsContactUnverified,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    contact.contact,
                    style: theme.typography.emphasized.titleMedium.copyWith(
                      color: AppColors.text(isDark),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 36),
              child: Text(
                contact.isEmail
                    ? l10n.settingsContactTypeEmail
                    : l10n.settingsContactTypePhone,
                style: theme.typography.emphasized.labelMedium.copyWith(
                  color: AppColors.textSecondary(isDark),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        deliveryLabel,
                        style: theme.typography.emphasized.bodyMedium.copyWith(
                          color: AppColors.text(isDark),
                        ),
                      ),
                      Text(
                        contact.verified
                            ? l10n.settingsContactDeliveryDescription
                            : l10n.settingsContactVerificationRequired,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary(isDark),
                        ),
                      ),
                    ],
                  ),
                ),
                M3ESwitch(
                  value: contact.notify,
                  semanticLabel: deliveryLabel,
                  onChanged: !isBusy
                      ? (value) => _setDelivery(contact, value)
                      : null,
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (contact.canRemove || !contact.verified)
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: Wrap(
                  spacing: 8,
                  children: [
                    // R1.23: a contact the donor holds but never proved is proved with a code, here.
                    if (!contact.verified)
                      Semantics(
                        label: l10n.settingsVerifyContactSemantic(
                          contact.contact,
                        ),
                        excludeSemantics: true,
                        child: M3EButton(
                          onPressed: isBusy ? null : () => _openAdd(contact),
                          style: M3EButtonStyle.text,
                          child: Text(l10n.settingsVerifyContact),
                        ),
                      ),
                    if (contact.canRemove)
                      M3EButton(
                        onPressed: isBusy ? null : () => _confirmRemove(contact),
                        style: M3EButtonStyle.text,
                        child: Text(
                          removing
                              ? l10n.settingsContactRemoving
                              : l10n.settingsRemoveContact,
                        ),
                      ),
                  ],
                ),
              )
            else
              Text(
                l10n.settingsLastVerifiedContact,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary(isDark),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

final class _RemoveContactPage extends StatelessWidget {
  const _RemoveContactPage({required this.contact});

  final String contact;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = M3ETheme.of(context);
    return SettingsPage(
      title: l10n.settingsRemoveContactTitle,
      subtitle: l10n.settingsRemoveContactSubtitle,
      body: ListView(
        padding: const EdgeInsetsDirectional.all(16),
        children: [
          M3ECard(
            variant: M3ECardVariant.filled,
            color: theme.colorScheme.surface,
            padding: const EdgeInsetsDirectional.all(16),
            child: Text(l10n.settingsRemoveContactDescription(contact)),
          ),
          const SizedBox(height: 16),
          M3EButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.settingsRemoveContact),
          ),
          const SizedBox(height: 8),
          M3EButton(
            onPressed: () => Navigator.of(context).pop(),
            style: M3EButtonStyle.text,
            child: Text(l10n.settingsKeepContact),
          ),
        ],
      ),
    );
  }
}
