import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../data/repositories/donor_repository.dart';
import '../../../../domain/models/donor_models.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../theme/request_detail_theme.dart';
import '../../../core/top_alert.dart';
import '../../home/views/facility_details_page.dart';
import 'request_extras.dart';
import 'request_facility_section.dart';
import 'request_fulfillment_section.dart';
import 'request_need_hero.dart';

import 'package:material_symbols_icons/symbols.dart';

/// Shows the static donor guidance in a modal sheet.
void showRequestHelpSheet(BuildContext context) {
  final theme = M3ETheme.of(context);
  final l10n = AppLocalizations.of(context)!;
  M3EBottomSheet.show<void>(
    context,
    showDragHandle: true,
    builder: (context) => SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsetsDirectional.all(theme.spacing.xl),
        child: _HowYouCanHelp(l10n: l10n),
      ),
    ),
  );
}

/// Shows the requested blood group, the referral facility and live progress.
class RequestDetailSheet extends StatefulWidget {
  const RequestDetailSheet({
    super.key,
    required this.request,
    required this.repository,
    this.donorBloodType = 'O+',
  });

  final DonorBloodRequest request;
  final DonorRepository repository;
  final String donorBloodType;

  static void show(
    BuildContext context, {
    required DonorBloodRequest request,
    required DonorRepository repository,
    String donorBloodType = 'O+',
  }) {
    M3EBottomSheet.show<void>(
      context,
      showDragHandle: true,
      builder: (context) => RequestDetailSheet(
        request: request,
        repository: repository,
        donorBloodType: donorBloodType,
      ),
    );
  }

  @override
  State<RequestDetailSheet> createState() => _RequestDetailSheetState();
}

class _RequestDetailSheetState extends State<RequestDetailSheet> {
  late DonorBloodRequest _request;
  late final BloodFacility? _requestingFacility;
  late final DonationLocation? _requestingLocation;
  late final String _requestingAddress;

  @override
  void initState() {
    super.initState();
    _request = widget.request;
    final name = _request.facilityName.trim().toLowerCase();
    _requestingLocation = _request.locations
        .where(
          (location) =>
              location.isRequestingFacility ||
              location.name.trim().toLowerCase() == name,
        )
        .firstOrNull;
    _requestingFacility = widget.repository
        .getFacilities()
        .where(
          (facility) =>
              facility.id == _requestingLocation?.slug ||
              facility.name.trim().toLowerCase() == name,
        )
        .firstOrNull;
    final directoryAddress = _requestingFacility?.address ?? '';
    _requestingAddress = directoryAddress.isNotEmpty
        ? directoryAddress
        : _requestingLocation?.address ?? '';
  }

  void _openRequestingFacility() {
    if (_requestingFacility case final facility?) {
      FacilityDetailsPage.show(context, facility: facility);
    } else if (_requestingLocation case final location?) {
      _showLocationDetails(context, location);
    }
  }

  void _openLocation(DonationLocation location) {
    final slug = location.slug.trim().toLowerCase();
    final name = location.name.trim().toLowerCase();
    final facility = widget.repository
        .getFacilities()
        .where(
          (facility) =>
              facility.id.trim().toLowerCase() == slug ||
              facility.name.trim().toLowerCase() == name,
        )
        .firstOrNull;
    if (facility == null) {
      _showLocationDetails(context, location);
      return;
    }
    FacilityDetailsPage.show(
      context,
      facility: facility,
      distanceKm: location.distanceKm,
    );
  }

  void _togglePledge() {
    final l10n = AppLocalizations.of(context)!;
    final newPledged = widget.repository.toggleRequestPledge(
      _request.reference,
    );
    final updated = widget.repository.getBloodRequests().firstWhere(
      (r) => r.reference == _request.reference,
    );
    setState(() => _request = updated);
    TopAlert.show(
      context,
      newPledged
          ? l10n.requestDetailsPledgeAdded(_request.reference)
          : l10n.requestDetailsPledgeRemoved(_request.reference),
    );
  }

  void _showLocationDetails(BuildContext context, DonationLocation location) {
    M3EBottomSheet.show<void>(
      context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsetsDirectional.fromSTEB(24, 8, 24, 32),
          child: DonationLocationsSection(
            locations: [location],
            requestReference: _request.reference,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Material(
      color: theme.colorScheme.surface,
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsetsDirectional.only(bottom: theme.spacing.xxl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              RequestNeedHero(
                facilityName: _request.facilityName,
                facilityLogoUrl: _request.facilityLogoUrl,
                facilityInitials: _request.facilityInitials,
                bloodGroup: _request.bloodGroup.label,
                donationsNeeded: _request.donationsNeeded,
                isEmergency: _request.isEmergency,
                onHelpPressed: () => showRequestHelpSheet(context),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(
                  theme.spacing.lg,
                  theme.spacing.xs,
                  theme.spacing.lg,
                  0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    RequestGuidanceCard(request: _request),
                    RequestFacilitySection(
                      facilityName:
                          _requestingFacility?.name ?? _request.facilityName,
                      address: _requestingAddress,
                      acceptsDonations: _request.acceptsDonations,
                      onOpenFacility:
                          _requestingFacility != null ||
                              _requestingLocation != null
                          ? _openRequestingFacility
                          : null,
                      locations: _request.locations,
                      onOpenLocation: _openLocation,
                    ),
                    SizedBox(height: theme.spacing.xl),
                    RequestFulfillmentSection(request: _request),
                    if (!widget.repository.isLive) ...[
                      SizedBox(height: theme.spacing.lg),
                      M3EButton(
                        onPressed: _togglePledge,
                        icon: Icon(
                          _request.isPledged
                              ? Symbols.check_circle_rounded
                              : Symbols.volunteer_activism_rounded,
                        ),
                        label: Text(
                          _request.isPledged
                              ? l10n.requestDetailsPledged
                              : l10n.requestDetailsPledge,
                        ),
                        style: _request.isPledged
                            ? M3EButtonStyle.tonal
                            : M3EButtonStyle.filled,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

final class _HowYouCanHelp extends StatelessWidget {
  const _HowYouCanHelp({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Text(
            l10n.requestDetailsHowYouCanHelp,
            style: theme.textTheme.titleMedium,
          ),
        ),
        SizedBox(height: theme.spacing.sm),
        _HelpLine(text: l10n.requestDetailsHelpSleep),
        _HelpLine(text: l10n.requestDetailsHelpId),
        _HelpLine(text: l10n.requestDetailsHelpQr),
      ],
    );
  }
}

final class _HelpLine extends StatelessWidget {
  const _HelpLine({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = M3ETheme.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: theme.spacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ExcludeSemantics(
            child: Icon(
              Symbols.check_circle_rounded,
              size: RequestDetailTheme.of(context).iconSmall,
              color: theme.colorScheme.primary,
            ),
          ),
          SizedBox(width: theme.spacing.sm),
          Expanded(
            child: Text(
              text,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
