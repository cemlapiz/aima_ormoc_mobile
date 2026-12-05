// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donor_request_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DonorRequestResource extends DonorRequestResource {
  @override
  final String reference;
  @override
  final String status;
  @override
  final String statusLabel;
  @override
  final String facilityName;
  @override
  final String? facilityLogoUrl;
  @override
  final String? facilityInitials;
  @override
  final String bloodGroup;
  @override
  final int donationsNeeded;
  @override
  final int donationsOngoing;
  @override
  final int unitsReadyOnSite;
  @override
  final bool? acceptsDonations;
  @override
  final bool isEmergency;
  @override
  final String? publishedAt;
  @override
  final String? shareUrl;
  @override
  final DonorRequestResourceGuidance guidance;
  @override
  final BuiltList<DonorRequestResourceDonationLocationsInner> donationLocations;

  factory _$DonorRequestResource([
    void Function(DonorRequestResourceBuilder)? updates,
  ]) => (DonorRequestResourceBuilder()..update(updates))._build();

  _$DonorRequestResource._({
    required this.reference,
    required this.status,
    required this.statusLabel,
    required this.facilityName,
    this.facilityLogoUrl,
    this.facilityInitials,
    required this.bloodGroup,
    required this.donationsNeeded,
    required this.donationsOngoing,
    required this.unitsReadyOnSite,
    this.acceptsDonations,
    required this.isEmergency,
    this.publishedAt,
    this.shareUrl,
    required this.guidance,
    required this.donationLocations,
  }) : super._();
  @override
  DonorRequestResource rebuild(
    void Function(DonorRequestResourceBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  DonorRequestResourceBuilder toBuilder() =>
      DonorRequestResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DonorRequestResource &&
        reference == other.reference &&
        status == other.status &&
        statusLabel == other.statusLabel &&
        facilityName == other.facilityName &&
        facilityLogoUrl == other.facilityLogoUrl &&
        facilityInitials == other.facilityInitials &&
        bloodGroup == other.bloodGroup &&
        donationsNeeded == other.donationsNeeded &&
        donationsOngoing == other.donationsOngoing &&
        unitsReadyOnSite == other.unitsReadyOnSite &&
        acceptsDonations == other.acceptsDonations &&
        isEmergency == other.isEmergency &&
        publishedAt == other.publishedAt &&
        shareUrl == other.shareUrl &&
        guidance == other.guidance &&
        donationLocations == other.donationLocations;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, reference.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, statusLabel.hashCode);
    _$hash = $jc(_$hash, facilityName.hashCode);
    _$hash = $jc(_$hash, facilityLogoUrl.hashCode);
    _$hash = $jc(_$hash, facilityInitials.hashCode);
    _$hash = $jc(_$hash, bloodGroup.hashCode);
    _$hash = $jc(_$hash, donationsNeeded.hashCode);
    _$hash = $jc(_$hash, donationsOngoing.hashCode);
    _$hash = $jc(_$hash, unitsReadyOnSite.hashCode);
    _$hash = $jc(_$hash, acceptsDonations.hashCode);
    _$hash = $jc(_$hash, isEmergency.hashCode);
    _$hash = $jc(_$hash, publishedAt.hashCode);
    _$hash = $jc(_$hash, shareUrl.hashCode);
    _$hash = $jc(_$hash, guidance.hashCode);
    _$hash = $jc(_$hash, donationLocations.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DonorRequestResource')
          ..add('reference', reference)
          ..add('status', status)
          ..add('statusLabel', statusLabel)
          ..add('facilityName', facilityName)
          ..add('facilityLogoUrl', facilityLogoUrl)
          ..add('facilityInitials', facilityInitials)
          ..add('bloodGroup', bloodGroup)
          ..add('donationsNeeded', donationsNeeded)
          ..add('donationsOngoing', donationsOngoing)
          ..add('unitsReadyOnSite', unitsReadyOnSite)
          ..add('acceptsDonations', acceptsDonations)
          ..add('isEmergency', isEmergency)
          ..add('publishedAt', publishedAt)
          ..add('shareUrl', shareUrl)
          ..add('guidance', guidance)
          ..add('donationLocations', donationLocations))
        .toString();
  }
}

class DonorRequestResourceBuilder
    implements Builder<DonorRequestResource, DonorRequestResourceBuilder> {
  _$DonorRequestResource? _$v;

  String? _reference;
  String? get reference => _$this._reference;
  set reference(String? reference) => _$this._reference = reference;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  String? _statusLabel;
  String? get statusLabel => _$this._statusLabel;
  set statusLabel(String? statusLabel) => _$this._statusLabel = statusLabel;

  String? _facilityName;
  String? get facilityName => _$this._facilityName;
  set facilityName(String? facilityName) => _$this._facilityName = facilityName;

  String? _facilityLogoUrl;
  String? get facilityLogoUrl => _$this._facilityLogoUrl;
  set facilityLogoUrl(String? facilityLogoUrl) =>
      _$this._facilityLogoUrl = facilityLogoUrl;

  String? _facilityInitials;
  String? get facilityInitials => _$this._facilityInitials;
  set facilityInitials(String? facilityInitials) =>
      _$this._facilityInitials = facilityInitials;

  String? _bloodGroup;
  String? get bloodGroup => _$this._bloodGroup;
  set bloodGroup(String? bloodGroup) => _$this._bloodGroup = bloodGroup;

  int? _donationsNeeded;
  int? get donationsNeeded => _$this._donationsNeeded;
  set donationsNeeded(int? donationsNeeded) =>
      _$this._donationsNeeded = donationsNeeded;

  int? _donationsOngoing;
  int? get donationsOngoing => _$this._donationsOngoing;
  set donationsOngoing(int? donationsOngoing) =>
      _$this._donationsOngoing = donationsOngoing;

  int? _unitsReadyOnSite;
  int? get unitsReadyOnSite => _$this._unitsReadyOnSite;
  set unitsReadyOnSite(int? unitsReadyOnSite) =>
      _$this._unitsReadyOnSite = unitsReadyOnSite;

  bool? _acceptsDonations;
  bool? get acceptsDonations => _$this._acceptsDonations;
  set acceptsDonations(bool? acceptsDonations) =>
      _$this._acceptsDonations = acceptsDonations;

  bool? _isEmergency;
  bool? get isEmergency => _$this._isEmergency;
  set isEmergency(bool? isEmergency) => _$this._isEmergency = isEmergency;

  String? _publishedAt;
  String? get publishedAt => _$this._publishedAt;
  set publishedAt(String? publishedAt) => _$this._publishedAt = publishedAt;

  String? _shareUrl;
  String? get shareUrl => _$this._shareUrl;
  set shareUrl(String? shareUrl) => _$this._shareUrl = shareUrl;

  DonorRequestResourceGuidanceBuilder? _guidance;
  DonorRequestResourceGuidanceBuilder get guidance =>
      _$this._guidance ??= DonorRequestResourceGuidanceBuilder();
  set guidance(DonorRequestResourceGuidanceBuilder? guidance) =>
      _$this._guidance = guidance;

  ListBuilder<DonorRequestResourceDonationLocationsInner>? _donationLocations;
  ListBuilder<DonorRequestResourceDonationLocationsInner>
  get donationLocations => _$this._donationLocations ??=
      ListBuilder<DonorRequestResourceDonationLocationsInner>();
  set donationLocations(
    ListBuilder<DonorRequestResourceDonationLocationsInner>? donationLocations,
  ) => _$this._donationLocations = donationLocations;

  DonorRequestResourceBuilder() {
    DonorRequestResource._defaults(this);
  }

  DonorRequestResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _reference = $v.reference;
      _status = $v.status;
      _statusLabel = $v.statusLabel;
      _facilityName = $v.facilityName;
      _facilityLogoUrl = $v.facilityLogoUrl;
      _facilityInitials = $v.facilityInitials;
      _bloodGroup = $v.bloodGroup;
      _donationsNeeded = $v.donationsNeeded;
      _donationsOngoing = $v.donationsOngoing;
      _unitsReadyOnSite = $v.unitsReadyOnSite;
      _acceptsDonations = $v.acceptsDonations;
      _isEmergency = $v.isEmergency;
      _publishedAt = $v.publishedAt;
      _shareUrl = $v.shareUrl;
      _guidance = $v.guidance.toBuilder();
      _donationLocations = $v.donationLocations.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DonorRequestResource other) {
    _$v = other as _$DonorRequestResource;
  }

  @override
  void update(void Function(DonorRequestResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DonorRequestResource build() => _build();

  _$DonorRequestResource _build() {
    _$DonorRequestResource _$result;
    try {
      _$result =
          _$v ??
          _$DonorRequestResource._(
            reference: BuiltValueNullFieldError.checkNotNull(
              reference,
              r'DonorRequestResource',
              'reference',
            ),
            status: BuiltValueNullFieldError.checkNotNull(
              status,
              r'DonorRequestResource',
              'status',
            ),
            statusLabel: BuiltValueNullFieldError.checkNotNull(
              statusLabel,
              r'DonorRequestResource',
              'statusLabel',
            ),
            facilityName: BuiltValueNullFieldError.checkNotNull(
              facilityName,
              r'DonorRequestResource',
              'facilityName',
            ),
            facilityLogoUrl: facilityLogoUrl,
            facilityInitials: facilityInitials,
            bloodGroup: BuiltValueNullFieldError.checkNotNull(
              bloodGroup,
              r'DonorRequestResource',
              'bloodGroup',
            ),
            donationsNeeded: BuiltValueNullFieldError.checkNotNull(
              donationsNeeded,
              r'DonorRequestResource',
              'donationsNeeded',
            ),
            donationsOngoing: BuiltValueNullFieldError.checkNotNull(
              donationsOngoing,
              r'DonorRequestResource',
              'donationsOngoing',
            ),
            unitsReadyOnSite: BuiltValueNullFieldError.checkNotNull(
              unitsReadyOnSite,
              r'DonorRequestResource',
              'unitsReadyOnSite',
            ),
            acceptsDonations: acceptsDonations,
            isEmergency: BuiltValueNullFieldError.checkNotNull(
              isEmergency,
              r'DonorRequestResource',
              'isEmergency',
            ),
            publishedAt: publishedAt,
            shareUrl: shareUrl,
            guidance: guidance.build(),
            donationLocations: donationLocations.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'guidance';
        guidance.build();
        _$failedField = 'donationLocations';
        donationLocations.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'DonorRequestResource',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
