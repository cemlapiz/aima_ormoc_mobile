// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_location_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReportLocationRequest extends ReportLocationRequest {
  @override
  final num latitude;
  @override
  final num longitude;

  factory _$ReportLocationRequest([
    void Function(ReportLocationRequestBuilder)? updates,
  ]) => (ReportLocationRequestBuilder()..update(updates))._build();

  _$ReportLocationRequest._({required this.latitude, required this.longitude})
    : super._();
  @override
  ReportLocationRequest rebuild(
    void Function(ReportLocationRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ReportLocationRequestBuilder toBuilder() =>
      ReportLocationRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReportLocationRequest &&
        latitude == other.latitude &&
        longitude == other.longitude;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, latitude.hashCode);
    _$hash = $jc(_$hash, longitude.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReportLocationRequest')
          ..add('latitude', latitude)
          ..add('longitude', longitude))
        .toString();
  }
}

class ReportLocationRequestBuilder
    implements Builder<ReportLocationRequest, ReportLocationRequestBuilder> {
  _$ReportLocationRequest? _$v;

  num? _latitude;
  num? get latitude => _$this._latitude;
  set latitude(num? latitude) => _$this._latitude = latitude;

  num? _longitude;
  num? get longitude => _$this._longitude;
  set longitude(num? longitude) => _$this._longitude = longitude;

  ReportLocationRequestBuilder() {
    ReportLocationRequest._defaults(this);
  }

  ReportLocationRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _latitude = $v.latitude;
      _longitude = $v.longitude;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReportLocationRequest other) {
    _$v = other as _$ReportLocationRequest;
  }

  @override
  void update(void Function(ReportLocationRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReportLocationRequest build() => _build();

  _$ReportLocationRequest _build() {
    final _$result =
        _$v ??
        _$ReportLocationRequest._(
          latitude: BuiltValueNullFieldError.checkNotNull(
            latitude,
            r'ReportLocationRequest',
            'latitude',
          ),
          longitude: BuiltValueNullFieldError.checkNotNull(
            longitude,
            r'ReportLocationRequest',
            'longitude',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
