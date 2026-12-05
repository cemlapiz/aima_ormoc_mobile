// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donor_request_resource_donation_locations_inner_donation_days_and_hrs_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner
    extends DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner {
  @override
  final String day;
  @override
  final bool is24h;
  @override
  final String? open;
  @override
  final String? close;

  factory _$DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner([
    void Function(
      DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInnerBuilder,
    )?
    updates,
  ]) =>
      (DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInnerBuilder()
            ..update(updates))
          ._build();

  _$DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner._({
    required this.day,
    required this.is24h,
    this.open,
    this.close,
  }) : super._();
  @override
  DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner rebuild(
    void Function(
      DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInnerBuilder,
    )
    updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInnerBuilder
  toBuilder() =>
      DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInnerBuilder()
        ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner &&
        day == other.day &&
        is24h == other.is24h &&
        open == other.open &&
        close == other.close;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, day.hashCode);
    _$hash = $jc(_$hash, is24h.hashCode);
    _$hash = $jc(_$hash, open.hashCode);
    _$hash = $jc(_$hash, close.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner',
          )
          ..add('day', day)
          ..add('is24h', is24h)
          ..add('open', open)
          ..add('close', close))
        .toString();
  }
}

class DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInnerBuilder
    implements
        Builder<
          DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner,
          DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInnerBuilder
        > {
  _$DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner? _$v;

  String? _day;
  String? get day => _$this._day;
  set day(String? day) => _$this._day = day;

  bool? _is24h;
  bool? get is24h => _$this._is24h;
  set is24h(bool? is24h) => _$this._is24h = is24h;

  String? _open;
  String? get open => _$this._open;
  set open(String? open) => _$this._open = open;

  String? _close;
  String? get close => _$this._close;
  set close(String? close) => _$this._close = close;

  DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInnerBuilder() {
    DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner._defaults(
      this,
    );
  }

  DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInnerBuilder
  get _$this {
    final $v = _$v;
    if ($v != null) {
      _day = $v.day;
      _is24h = $v.is24h;
      _open = $v.open;
      _close = $v.close;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
    DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner other,
  ) {
    _$v =
        other
            as _$DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner;
  }

  @override
  void update(
    void Function(
      DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInnerBuilder,
    )?
    updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner build() =>
      _build();

  _$DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner _build() {
    final _$result =
        _$v ??
        _$DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner._(
          day: BuiltValueNullFieldError.checkNotNull(
            day,
            r'DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner',
            'day',
          ),
          is24h: BuiltValueNullFieldError.checkNotNull(
            is24h,
            r'DonorRequestResourceDonationLocationsInnerDonationDaysAndHrsInner',
            'is24h',
          ),
          open: open,
          close: close,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
