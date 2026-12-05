// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_sharing_show200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LocationSharingShow200Response extends LocationSharingShow200Response {
  @override
  final LocationSharingResource data;

  factory _$LocationSharingShow200Response([
    void Function(LocationSharingShow200ResponseBuilder)? updates,
  ]) => (LocationSharingShow200ResponseBuilder()..update(updates))._build();

  _$LocationSharingShow200Response._({required this.data}) : super._();
  @override
  LocationSharingShow200Response rebuild(
    void Function(LocationSharingShow200ResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  LocationSharingShow200ResponseBuilder toBuilder() =>
      LocationSharingShow200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LocationSharingShow200Response && data == other.data;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'LocationSharingShow200Response',
    )..add('data', data)).toString();
  }
}

class LocationSharingShow200ResponseBuilder
    implements
        Builder<
          LocationSharingShow200Response,
          LocationSharingShow200ResponseBuilder
        > {
  _$LocationSharingShow200Response? _$v;

  LocationSharingResourceBuilder? _data;
  LocationSharingResourceBuilder get data =>
      _$this._data ??= LocationSharingResourceBuilder();
  set data(LocationSharingResourceBuilder? data) => _$this._data = data;

  LocationSharingShow200ResponseBuilder() {
    LocationSharingShow200Response._defaults(this);
  }

  LocationSharingShow200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LocationSharingShow200Response other) {
    _$v = other as _$LocationSharingShow200Response;
  }

  @override
  void update(void Function(LocationSharingShow200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LocationSharingShow200Response build() => _build();

  _$LocationSharingShow200Response _build() {
    _$LocationSharingShow200Response _$result;
    try {
      _$result = _$v ?? _$LocationSharingShow200Response._(data: data.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'LocationSharingShow200Response',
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
