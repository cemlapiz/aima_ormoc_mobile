// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donor_profile_toggle_live_location_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DonorProfileToggleLiveLocationRequest
    extends DonorProfileToggleLiveLocationRequest {
  @override
  final bool consented;

  factory _$DonorProfileToggleLiveLocationRequest([
    void Function(DonorProfileToggleLiveLocationRequestBuilder)? updates,
  ]) => (DonorProfileToggleLiveLocationRequestBuilder()..update(updates))
      ._build();

  _$DonorProfileToggleLiveLocationRequest._({required this.consented})
    : super._();
  @override
  DonorProfileToggleLiveLocationRequest rebuild(
    void Function(DonorProfileToggleLiveLocationRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  DonorProfileToggleLiveLocationRequestBuilder toBuilder() =>
      DonorProfileToggleLiveLocationRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DonorProfileToggleLiveLocationRequest &&
        consented == other.consented;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, consented.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'DonorProfileToggleLiveLocationRequest',
    )..add('consented', consented)).toString();
  }
}

class DonorProfileToggleLiveLocationRequestBuilder
    implements
        Builder<
          DonorProfileToggleLiveLocationRequest,
          DonorProfileToggleLiveLocationRequestBuilder
        > {
  _$DonorProfileToggleLiveLocationRequest? _$v;

  bool? _consented;
  bool? get consented => _$this._consented;
  set consented(bool? consented) => _$this._consented = consented;

  DonorProfileToggleLiveLocationRequestBuilder() {
    DonorProfileToggleLiveLocationRequest._defaults(this);
  }

  DonorProfileToggleLiveLocationRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _consented = $v.consented;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DonorProfileToggleLiveLocationRequest other) {
    _$v = other as _$DonorProfileToggleLiveLocationRequest;
  }

  @override
  void update(
    void Function(DonorProfileToggleLiveLocationRequestBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  DonorProfileToggleLiveLocationRequest build() => _build();

  _$DonorProfileToggleLiveLocationRequest _build() {
    final _$result =
        _$v ??
        _$DonorProfileToggleLiveLocationRequest._(
          consented: BuiltValueNullFieldError.checkNotNull(
            consented,
            r'DonorProfileToggleLiveLocationRequest',
            'consented',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
