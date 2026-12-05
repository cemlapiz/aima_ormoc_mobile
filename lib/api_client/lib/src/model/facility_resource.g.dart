// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'facility_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$FacilityResource extends FacilityResource {
  @override
  final String slug;
  @override
  final String name;
  @override
  final String? logoUrl;
  @override
  final String initials;
  @override
  final String kind;
  @override
  final bool acceptsDonations;
  @override
  final String? address;
  @override
  final String mapsQuery;
  @override
  final String hoursToday;
  @override
  final BuiltList<
    DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner
  >
  workDaysAndHrs;
  @override
  final BuiltList<
    DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner
  >
  donationDaysAndHrs;
  @override
  final BuiltList<DonorRequestResourceDonationLocationsInnerContactsInner>
  contacts;
  @override
  final BuiltList<FacilityResourceScarcityInner> scarcity;
  @override
  final BuiltList<FacilityResourceScarcityGroupsInner> scarcityGroups;

  factory _$FacilityResource([
    void Function(FacilityResourceBuilder)? updates,
  ]) => (FacilityResourceBuilder()..update(updates))._build();

  _$FacilityResource._({
    required this.slug,
    required this.name,
    this.logoUrl,
    required this.initials,
    required this.kind,
    required this.acceptsDonations,
    this.address,
    required this.mapsQuery,
    required this.hoursToday,
    required this.workDaysAndHrs,
    required this.donationDaysAndHrs,
    required this.contacts,
    required this.scarcity,
    required this.scarcityGroups,
  }) : super._();
  @override
  FacilityResource rebuild(void Function(FacilityResourceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  FacilityResourceBuilder toBuilder() =>
      FacilityResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FacilityResource &&
        slug == other.slug &&
        name == other.name &&
        logoUrl == other.logoUrl &&
        initials == other.initials &&
        kind == other.kind &&
        acceptsDonations == other.acceptsDonations &&
        address == other.address &&
        mapsQuery == other.mapsQuery &&
        hoursToday == other.hoursToday &&
        workDaysAndHrs == other.workDaysAndHrs &&
        donationDaysAndHrs == other.donationDaysAndHrs &&
        contacts == other.contacts &&
        scarcity == other.scarcity &&
        scarcityGroups == other.scarcityGroups;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, slug.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, logoUrl.hashCode);
    _$hash = $jc(_$hash, initials.hashCode);
    _$hash = $jc(_$hash, kind.hashCode);
    _$hash = $jc(_$hash, acceptsDonations.hashCode);
    _$hash = $jc(_$hash, address.hashCode);
    _$hash = $jc(_$hash, mapsQuery.hashCode);
    _$hash = $jc(_$hash, hoursToday.hashCode);
    _$hash = $jc(_$hash, workDaysAndHrs.hashCode);
    _$hash = $jc(_$hash, donationDaysAndHrs.hashCode);
    _$hash = $jc(_$hash, contacts.hashCode);
    _$hash = $jc(_$hash, scarcity.hashCode);
    _$hash = $jc(_$hash, scarcityGroups.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'FacilityResource')
          ..add('slug', slug)
          ..add('name', name)
          ..add('logoUrl', logoUrl)
          ..add('initials', initials)
          ..add('kind', kind)
          ..add('acceptsDonations', acceptsDonations)
          ..add('address', address)
          ..add('mapsQuery', mapsQuery)
          ..add('hoursToday', hoursToday)
          ..add('workDaysAndHrs', workDaysAndHrs)
          ..add('donationDaysAndHrs', donationDaysAndHrs)
          ..add('contacts', contacts)
          ..add('scarcity', scarcity)
          ..add('scarcityGroups', scarcityGroups))
        .toString();
  }
}

class FacilityResourceBuilder
    implements Builder<FacilityResource, FacilityResourceBuilder> {
  _$FacilityResource? _$v;

  String? _slug;
  String? get slug => _$this._slug;
  set slug(String? slug) => _$this._slug = slug;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _logoUrl;
  String? get logoUrl => _$this._logoUrl;
  set logoUrl(String? logoUrl) => _$this._logoUrl = logoUrl;

  String? _initials;
  String? get initials => _$this._initials;
  set initials(String? initials) => _$this._initials = initials;

  String? _kind;
  String? get kind => _$this._kind;
  set kind(String? kind) => _$this._kind = kind;

  bool? _acceptsDonations;
  bool? get acceptsDonations => _$this._acceptsDonations;
  set acceptsDonations(bool? acceptsDonations) =>
      _$this._acceptsDonations = acceptsDonations;

  String? _address;
  String? get address => _$this._address;
  set address(String? address) => _$this._address = address;

  String? _mapsQuery;
  String? get mapsQuery => _$this._mapsQuery;
  set mapsQuery(String? mapsQuery) => _$this._mapsQuery = mapsQuery;

  String? _hoursToday;
  String? get hoursToday => _$this._hoursToday;
  set hoursToday(String? hoursToday) => _$this._hoursToday = hoursToday;

  ListBuilder<
    DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner
  >?
  _workDaysAndHrs;
  ListBuilder<DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner>
  get workDaysAndHrs => _$this._workDaysAndHrs ??=
      ListBuilder<
        DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner
      >();
  set workDaysAndHrs(
    ListBuilder<
      DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner
    >?
    workDaysAndHrs,
  ) => _$this._workDaysAndHrs = workDaysAndHrs;

  ListBuilder<
    DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner
  >?
  _donationDaysAndHrs;
  ListBuilder<DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner>
  get donationDaysAndHrs => _$this._donationDaysAndHrs ??=
      ListBuilder<
        DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner
      >();
  set donationDaysAndHrs(
    ListBuilder<
      DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner
    >?
    donationDaysAndHrs,
  ) => _$this._donationDaysAndHrs = donationDaysAndHrs;

  ListBuilder<DonorRequestResourceDonationLocationsInnerContactsInner>?
  _contacts;
  ListBuilder<DonorRequestResourceDonationLocationsInnerContactsInner>
  get contacts => _$this._contacts ??=
      ListBuilder<DonorRequestResourceDonationLocationsInnerContactsInner>();
  set contacts(
    ListBuilder<DonorRequestResourceDonationLocationsInnerContactsInner>?
    contacts,
  ) => _$this._contacts = contacts;

  ListBuilder<FacilityResourceScarcityInner>? _scarcity;
  ListBuilder<FacilityResourceScarcityInner> get scarcity =>
      _$this._scarcity ??= ListBuilder<FacilityResourceScarcityInner>();
  set scarcity(ListBuilder<FacilityResourceScarcityInner>? scarcity) =>
      _$this._scarcity = scarcity;

  ListBuilder<FacilityResourceScarcityGroupsInner>? _scarcityGroups;
  ListBuilder<FacilityResourceScarcityGroupsInner> get scarcityGroups =>
      _$this._scarcityGroups ??=
          ListBuilder<FacilityResourceScarcityGroupsInner>();
  set scarcityGroups(
    ListBuilder<FacilityResourceScarcityGroupsInner>? scarcityGroups,
  ) => _$this._scarcityGroups = scarcityGroups;

  FacilityResourceBuilder() {
    FacilityResource._defaults(this);
  }

  FacilityResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _slug = $v.slug;
      _name = $v.name;
      _logoUrl = $v.logoUrl;
      _initials = $v.initials;
      _kind = $v.kind;
      _acceptsDonations = $v.acceptsDonations;
      _address = $v.address;
      _mapsQuery = $v.mapsQuery;
      _hoursToday = $v.hoursToday;
      _workDaysAndHrs = $v.workDaysAndHrs.toBuilder();
      _donationDaysAndHrs = $v.donationDaysAndHrs.toBuilder();
      _contacts = $v.contacts.toBuilder();
      _scarcity = $v.scarcity.toBuilder();
      _scarcityGroups = $v.scarcityGroups.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FacilityResource other) {
    _$v = other as _$FacilityResource;
  }

  @override
  void update(void Function(FacilityResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FacilityResource build() => _build();

  _$FacilityResource _build() {
    _$FacilityResource _$result;
    try {
      _$result =
          _$v ??
          _$FacilityResource._(
            slug: BuiltValueNullFieldError.checkNotNull(
              slug,
              r'FacilityResource',
              'slug',
            ),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'FacilityResource',
              'name',
            ),
            logoUrl: logoUrl,
            initials: BuiltValueNullFieldError.checkNotNull(
              initials,
              r'FacilityResource',
              'initials',
            ),
            kind: BuiltValueNullFieldError.checkNotNull(
              kind,
              r'FacilityResource',
              'kind',
            ),
            acceptsDonations: BuiltValueNullFieldError.checkNotNull(
              acceptsDonations,
              r'FacilityResource',
              'acceptsDonations',
            ),
            address: address,
            mapsQuery: BuiltValueNullFieldError.checkNotNull(
              mapsQuery,
              r'FacilityResource',
              'mapsQuery',
            ),
            hoursToday: BuiltValueNullFieldError.checkNotNull(
              hoursToday,
              r'FacilityResource',
              'hoursToday',
            ),
            workDaysAndHrs: workDaysAndHrs.build(),
            donationDaysAndHrs: donationDaysAndHrs.build(),
            contacts: contacts.build(),
            scarcity: scarcity.build(),
            scarcityGroups: scarcityGroups.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'workDaysAndHrs';
        workDaysAndHrs.build();
        _$failedField = 'donationDaysAndHrs';
        donationDaysAndHrs.build();
        _$failedField = 'contacts';
        contacts.build();
        _$failedField = 'scarcity';
        scarcity.build();
        _$failedField = 'scarcityGroups';
        scarcityGroups.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'FacilityResource',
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
