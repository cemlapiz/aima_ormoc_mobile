// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donor_request_resource_donation_locations_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DonorRequestResourceDonationLocationsInner
    extends DonorRequestResourceDonationLocationsInner {
  @override
  final String slug;
  @override
  final String name;
  @override
  final String? address;
  @override
  final String mapsQuery;
  @override
  final num? distanceKm;
  @override
  final bool isRequestingFacility;
  @override
  final String hoursToday;
  @override
  final BuiltList<
    DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner
  >
  donationDaysAndHrs;
  @override
  final BuiltList<DonorRequestResourceDonationLocationsInnerContactsInner>
  contacts;

  factory _$DonorRequestResourceDonationLocationsInner([
    void Function(DonorRequestResourceDonationLocationsInnerBuilder)? updates,
  ]) => (DonorRequestResourceDonationLocationsInnerBuilder()..update(updates))
      ._build();

  _$DonorRequestResourceDonationLocationsInner._({
    required this.slug,
    required this.name,
    this.address,
    required this.mapsQuery,
    this.distanceKm,
    required this.isRequestingFacility,
    required this.hoursToday,
    required this.donationDaysAndHrs,
    required this.contacts,
  }) : super._();
  @override
  DonorRequestResourceDonationLocationsInner rebuild(
    void Function(DonorRequestResourceDonationLocationsInnerBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  DonorRequestResourceDonationLocationsInnerBuilder toBuilder() =>
      DonorRequestResourceDonationLocationsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DonorRequestResourceDonationLocationsInner &&
        slug == other.slug &&
        name == other.name &&
        address == other.address &&
        mapsQuery == other.mapsQuery &&
        distanceKm == other.distanceKm &&
        isRequestingFacility == other.isRequestingFacility &&
        hoursToday == other.hoursToday &&
        donationDaysAndHrs == other.donationDaysAndHrs &&
        contacts == other.contacts;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, slug.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, address.hashCode);
    _$hash = $jc(_$hash, mapsQuery.hashCode);
    _$hash = $jc(_$hash, distanceKm.hashCode);
    _$hash = $jc(_$hash, isRequestingFacility.hashCode);
    _$hash = $jc(_$hash, hoursToday.hashCode);
    _$hash = $jc(_$hash, donationDaysAndHrs.hashCode);
    _$hash = $jc(_$hash, contacts.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'DonorRequestResourceDonationLocationsInner',
          )
          ..add('slug', slug)
          ..add('name', name)
          ..add('address', address)
          ..add('mapsQuery', mapsQuery)
          ..add('distanceKm', distanceKm)
          ..add('isRequestingFacility', isRequestingFacility)
          ..add('hoursToday', hoursToday)
          ..add('donationDaysAndHrs', donationDaysAndHrs)
          ..add('contacts', contacts))
        .toString();
  }
}

class DonorRequestResourceDonationLocationsInnerBuilder
    implements
        Builder<
          DonorRequestResourceDonationLocationsInner,
          DonorRequestResourceDonationLocationsInnerBuilder
        > {
  _$DonorRequestResourceDonationLocationsInner? _$v;

  String? _slug;
  String? get slug => _$this._slug;
  set slug(String? slug) => _$this._slug = slug;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _address;
  String? get address => _$this._address;
  set address(String? address) => _$this._address = address;

  String? _mapsQuery;
  String? get mapsQuery => _$this._mapsQuery;
  set mapsQuery(String? mapsQuery) => _$this._mapsQuery = mapsQuery;

  num? _distanceKm;
  num? get distanceKm => _$this._distanceKm;
  set distanceKm(num? distanceKm) => _$this._distanceKm = distanceKm;

  bool? _isRequestingFacility;
  bool? get isRequestingFacility => _$this._isRequestingFacility;
  set isRequestingFacility(bool? isRequestingFacility) =>
      _$this._isRequestingFacility = isRequestingFacility;

  String? _hoursToday;
  String? get hoursToday => _$this._hoursToday;
  set hoursToday(String? hoursToday) => _$this._hoursToday = hoursToday;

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

  DonorRequestResourceDonationLocationsInnerBuilder() {
    DonorRequestResourceDonationLocationsInner._defaults(this);
  }

  DonorRequestResourceDonationLocationsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _slug = $v.slug;
      _name = $v.name;
      _address = $v.address;
      _mapsQuery = $v.mapsQuery;
      _distanceKm = $v.distanceKm;
      _isRequestingFacility = $v.isRequestingFacility;
      _hoursToday = $v.hoursToday;
      _donationDaysAndHrs = $v.donationDaysAndHrs.toBuilder();
      _contacts = $v.contacts.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DonorRequestResourceDonationLocationsInner other) {
    _$v = other as _$DonorRequestResourceDonationLocationsInner;
  }

  @override
  void update(
    void Function(DonorRequestResourceDonationLocationsInnerBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  DonorRequestResourceDonationLocationsInner build() => _build();

  _$DonorRequestResourceDonationLocationsInner _build() {
    _$DonorRequestResourceDonationLocationsInner _$result;
    try {
      _$result =
          _$v ??
          _$DonorRequestResourceDonationLocationsInner._(
            slug: BuiltValueNullFieldError.checkNotNull(
              slug,
              r'DonorRequestResourceDonationLocationsInner',
              'slug',
            ),
            name: BuiltValueNullFieldError.checkNotNull(
              name,
              r'DonorRequestResourceDonationLocationsInner',
              'name',
            ),
            address: address,
            mapsQuery: BuiltValueNullFieldError.checkNotNull(
              mapsQuery,
              r'DonorRequestResourceDonationLocationsInner',
              'mapsQuery',
            ),
            distanceKm: distanceKm,
            isRequestingFacility: BuiltValueNullFieldError.checkNotNull(
              isRequestingFacility,
              r'DonorRequestResourceDonationLocationsInner',
              'isRequestingFacility',
            ),
            hoursToday: BuiltValueNullFieldError.checkNotNull(
              hoursToday,
              r'DonorRequestResourceDonationLocationsInner',
              'hoursToday',
            ),
            donationDaysAndHrs: donationDaysAndHrs.build(),
            contacts: contacts.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'donationDaysAndHrs';
        donationDaysAndHrs.build();
        _$failedField = 'contacts';
        contacts.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'DonorRequestResourceDonationLocationsInner',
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
