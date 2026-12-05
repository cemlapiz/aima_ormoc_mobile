// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donor_user_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DonorUserResource extends DonorUserResource {
  @override
  final int id;
  @override
  final String? email;
  @override
  final String firstName;
  @override
  final String lastName;
  @override
  final String displayName;
  @override
  final String donorId;
  @override
  final String? bloodType;
  @override
  final int totalDonations;
  @override
  final String? firstDonationOn;
  @override
  final String? lastDonationOn;
  @override
  final String nextDonation;
  @override
  final String? eligibleDate;
  @override
  final String eligibilityStatus;
  @override
  final bool liveLocationConsented;
  @override
  final String activeStatus;
  @override
  final int donorAccessVersion;
  @override
  final bool termsconditionsConsented;
  @override
  final bool requirePwChange;

  factory _$DonorUserResource([
    void Function(DonorUserResourceBuilder)? updates,
  ]) => (DonorUserResourceBuilder()..update(updates))._build();

  _$DonorUserResource._({
    required this.id,
    this.email,
    required this.firstName,
    required this.lastName,
    required this.displayName,
    required this.donorId,
    this.bloodType,
    required this.totalDonations,
    this.firstDonationOn,
    this.lastDonationOn,
    required this.nextDonation,
    this.eligibleDate,
    required this.eligibilityStatus,
    required this.liveLocationConsented,
    required this.activeStatus,
    required this.donorAccessVersion,
    required this.termsconditionsConsented,
    required this.requirePwChange,
  }) : super._();
  @override
  DonorUserResource rebuild(void Function(DonorUserResourceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DonorUserResourceBuilder toBuilder() =>
      DonorUserResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DonorUserResource &&
        id == other.id &&
        email == other.email &&
        firstName == other.firstName &&
        lastName == other.lastName &&
        displayName == other.displayName &&
        donorId == other.donorId &&
        bloodType == other.bloodType &&
        totalDonations == other.totalDonations &&
        firstDonationOn == other.firstDonationOn &&
        lastDonationOn == other.lastDonationOn &&
        nextDonation == other.nextDonation &&
        eligibleDate == other.eligibleDate &&
        eligibilityStatus == other.eligibilityStatus &&
        liveLocationConsented == other.liveLocationConsented &&
        activeStatus == other.activeStatus &&
        donorAccessVersion == other.donorAccessVersion &&
        termsconditionsConsented == other.termsconditionsConsented &&
        requirePwChange == other.requirePwChange;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, firstName.hashCode);
    _$hash = $jc(_$hash, lastName.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jc(_$hash, donorId.hashCode);
    _$hash = $jc(_$hash, bloodType.hashCode);
    _$hash = $jc(_$hash, totalDonations.hashCode);
    _$hash = $jc(_$hash, firstDonationOn.hashCode);
    _$hash = $jc(_$hash, lastDonationOn.hashCode);
    _$hash = $jc(_$hash, nextDonation.hashCode);
    _$hash = $jc(_$hash, eligibleDate.hashCode);
    _$hash = $jc(_$hash, eligibilityStatus.hashCode);
    _$hash = $jc(_$hash, liveLocationConsented.hashCode);
    _$hash = $jc(_$hash, activeStatus.hashCode);
    _$hash = $jc(_$hash, donorAccessVersion.hashCode);
    _$hash = $jc(_$hash, termsconditionsConsented.hashCode);
    _$hash = $jc(_$hash, requirePwChange.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DonorUserResource')
          ..add('id', id)
          ..add('email', email)
          ..add('firstName', firstName)
          ..add('lastName', lastName)
          ..add('displayName', displayName)
          ..add('donorId', donorId)
          ..add('bloodType', bloodType)
          ..add('totalDonations', totalDonations)
          ..add('firstDonationOn', firstDonationOn)
          ..add('lastDonationOn', lastDonationOn)
          ..add('nextDonation', nextDonation)
          ..add('eligibleDate', eligibleDate)
          ..add('eligibilityStatus', eligibilityStatus)
          ..add('liveLocationConsented', liveLocationConsented)
          ..add('activeStatus', activeStatus)
          ..add('donorAccessVersion', donorAccessVersion)
          ..add('termsconditionsConsented', termsconditionsConsented)
          ..add('requirePwChange', requirePwChange))
        .toString();
  }
}

class DonorUserResourceBuilder
    implements Builder<DonorUserResource, DonorUserResourceBuilder> {
  _$DonorUserResource? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _firstName;
  String? get firstName => _$this._firstName;
  set firstName(String? firstName) => _$this._firstName = firstName;

  String? _lastName;
  String? get lastName => _$this._lastName;
  set lastName(String? lastName) => _$this._lastName = lastName;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  String? _donorId;
  String? get donorId => _$this._donorId;
  set donorId(String? donorId) => _$this._donorId = donorId;

  String? _bloodType;
  String? get bloodType => _$this._bloodType;
  set bloodType(String? bloodType) => _$this._bloodType = bloodType;

  int? _totalDonations;
  int? get totalDonations => _$this._totalDonations;
  set totalDonations(int? totalDonations) =>
      _$this._totalDonations = totalDonations;

  String? _firstDonationOn;
  String? get firstDonationOn => _$this._firstDonationOn;
  set firstDonationOn(String? firstDonationOn) =>
      _$this._firstDonationOn = firstDonationOn;

  String? _lastDonationOn;
  String? get lastDonationOn => _$this._lastDonationOn;
  set lastDonationOn(String? lastDonationOn) =>
      _$this._lastDonationOn = lastDonationOn;

  String? _nextDonation;
  String? get nextDonation => _$this._nextDonation;
  set nextDonation(String? nextDonation) => _$this._nextDonation = nextDonation;

  String? _eligibleDate;
  String? get eligibleDate => _$this._eligibleDate;
  set eligibleDate(String? eligibleDate) => _$this._eligibleDate = eligibleDate;

  String? _eligibilityStatus;
  String? get eligibilityStatus => _$this._eligibilityStatus;
  set eligibilityStatus(String? eligibilityStatus) =>
      _$this._eligibilityStatus = eligibilityStatus;

  bool? _liveLocationConsented;
  bool? get liveLocationConsented => _$this._liveLocationConsented;
  set liveLocationConsented(bool? liveLocationConsented) =>
      _$this._liveLocationConsented = liveLocationConsented;

  String? _activeStatus;
  String? get activeStatus => _$this._activeStatus;
  set activeStatus(String? activeStatus) => _$this._activeStatus = activeStatus;

  int? _donorAccessVersion;
  int? get donorAccessVersion => _$this._donorAccessVersion;
  set donorAccessVersion(int? donorAccessVersion) =>
      _$this._donorAccessVersion = donorAccessVersion;

  bool? _termsconditionsConsented;
  bool? get termsconditionsConsented => _$this._termsconditionsConsented;
  set termsconditionsConsented(bool? termsconditionsConsented) =>
      _$this._termsconditionsConsented = termsconditionsConsented;

  bool? _requirePwChange;
  bool? get requirePwChange => _$this._requirePwChange;
  set requirePwChange(bool? requirePwChange) =>
      _$this._requirePwChange = requirePwChange;

  DonorUserResourceBuilder() {
    DonorUserResource._defaults(this);
  }

  DonorUserResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _email = $v.email;
      _firstName = $v.firstName;
      _lastName = $v.lastName;
      _displayName = $v.displayName;
      _donorId = $v.donorId;
      _bloodType = $v.bloodType;
      _totalDonations = $v.totalDonations;
      _firstDonationOn = $v.firstDonationOn;
      _lastDonationOn = $v.lastDonationOn;
      _nextDonation = $v.nextDonation;
      _eligibleDate = $v.eligibleDate;
      _eligibilityStatus = $v.eligibilityStatus;
      _liveLocationConsented = $v.liveLocationConsented;
      _activeStatus = $v.activeStatus;
      _donorAccessVersion = $v.donorAccessVersion;
      _termsconditionsConsented = $v.termsconditionsConsented;
      _requirePwChange = $v.requirePwChange;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DonorUserResource other) {
    _$v = other as _$DonorUserResource;
  }

  @override
  void update(void Function(DonorUserResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DonorUserResource build() => _build();

  _$DonorUserResource _build() {
    final _$result =
        _$v ??
        _$DonorUserResource._(
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'DonorUserResource',
            'id',
          ),
          email: email,
          firstName: BuiltValueNullFieldError.checkNotNull(
            firstName,
            r'DonorUserResource',
            'firstName',
          ),
          lastName: BuiltValueNullFieldError.checkNotNull(
            lastName,
            r'DonorUserResource',
            'lastName',
          ),
          displayName: BuiltValueNullFieldError.checkNotNull(
            displayName,
            r'DonorUserResource',
            'displayName',
          ),
          donorId: BuiltValueNullFieldError.checkNotNull(
            donorId,
            r'DonorUserResource',
            'donorId',
          ),
          bloodType: bloodType,
          totalDonations: BuiltValueNullFieldError.checkNotNull(
            totalDonations,
            r'DonorUserResource',
            'totalDonations',
          ),
          firstDonationOn: firstDonationOn,
          lastDonationOn: lastDonationOn,
          nextDonation: BuiltValueNullFieldError.checkNotNull(
            nextDonation,
            r'DonorUserResource',
            'nextDonation',
          ),
          eligibleDate: eligibleDate,
          eligibilityStatus: BuiltValueNullFieldError.checkNotNull(
            eligibilityStatus,
            r'DonorUserResource',
            'eligibilityStatus',
          ),
          liveLocationConsented: BuiltValueNullFieldError.checkNotNull(
            liveLocationConsented,
            r'DonorUserResource',
            'liveLocationConsented',
          ),
          activeStatus: BuiltValueNullFieldError.checkNotNull(
            activeStatus,
            r'DonorUserResource',
            'activeStatus',
          ),
          donorAccessVersion: BuiltValueNullFieldError.checkNotNull(
            donorAccessVersion,
            r'DonorUserResource',
            'donorAccessVersion',
          ),
          termsconditionsConsented: BuiltValueNullFieldError.checkNotNull(
            termsconditionsConsented,
            r'DonorUserResource',
            'termsconditionsConsented',
          ),
          requirePwChange: BuiltValueNullFieldError.checkNotNull(
            requirePwChange,
            r'DonorUserResource',
            'requirePwChange',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
