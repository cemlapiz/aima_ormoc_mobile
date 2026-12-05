// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donor_request_resource_donation_locations_inner_contacts_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DonorRequestResourceDonationLocationsInnerContactsInner
    extends DonorRequestResourceDonationLocationsInnerContactsInner {
  @override
  final String kind;
  @override
  final String value;

  factory _$DonorRequestResourceDonationLocationsInnerContactsInner([
    void Function(
      DonorRequestResourceDonationLocationsInnerContactsInnerBuilder,
    )?
    updates,
  ]) =>
      (DonorRequestResourceDonationLocationsInnerContactsInnerBuilder()
            ..update(updates))
          ._build();

  _$DonorRequestResourceDonationLocationsInnerContactsInner._({
    required this.kind,
    required this.value,
  }) : super._();
  @override
  DonorRequestResourceDonationLocationsInnerContactsInner rebuild(
    void Function(
      DonorRequestResourceDonationLocationsInnerContactsInnerBuilder,
    )
    updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  DonorRequestResourceDonationLocationsInnerContactsInnerBuilder toBuilder() =>
      DonorRequestResourceDonationLocationsInnerContactsInnerBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DonorRequestResourceDonationLocationsInnerContactsInner &&
        kind == other.kind &&
        value == other.value;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, kind.hashCode);
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'DonorRequestResourceDonationLocationsInnerContactsInner',
          )
          ..add('kind', kind)
          ..add('value', value))
        .toString();
  }
}

class DonorRequestResourceDonationLocationsInnerContactsInnerBuilder
    implements
        Builder<
          DonorRequestResourceDonationLocationsInnerContactsInner,
          DonorRequestResourceDonationLocationsInnerContactsInnerBuilder
        > {
  _$DonorRequestResourceDonationLocationsInnerContactsInner? _$v;

  String? _kind;
  String? get kind => _$this._kind;
  set kind(String? kind) => _$this._kind = kind;

  String? _value;
  String? get value => _$this._value;
  set value(String? value) => _$this._value = value;

  DonorRequestResourceDonationLocationsInnerContactsInnerBuilder() {
    DonorRequestResourceDonationLocationsInnerContactsInner._defaults(this);
  }

  DonorRequestResourceDonationLocationsInnerContactsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _kind = $v.kind;
      _value = $v.value;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DonorRequestResourceDonationLocationsInnerContactsInner other) {
    _$v = other as _$DonorRequestResourceDonationLocationsInnerContactsInner;
  }

  @override
  void update(
    void Function(
      DonorRequestResourceDonationLocationsInnerContactsInnerBuilder,
    )?
    updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  DonorRequestResourceDonationLocationsInnerContactsInner build() => _build();

  _$DonorRequestResourceDonationLocationsInnerContactsInner _build() {
    final _$result =
        _$v ??
        _$DonorRequestResourceDonationLocationsInnerContactsInner._(
          kind: BuiltValueNullFieldError.checkNotNull(
            kind,
            r'DonorRequestResourceDonationLocationsInnerContactsInner',
            'kind',
          ),
          value: BuiltValueNullFieldError.checkNotNull(
            value,
            r'DonorRequestResourceDonationLocationsInnerContactsInner',
            'value',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
