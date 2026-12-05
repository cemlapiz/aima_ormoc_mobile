// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'facility_index200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$FacilityIndex200Response extends FacilityIndex200Response {
  @override
  final BuiltList<FacilityResource> data;

  factory _$FacilityIndex200Response([
    void Function(FacilityIndex200ResponseBuilder)? updates,
  ]) => (FacilityIndex200ResponseBuilder()..update(updates))._build();

  _$FacilityIndex200Response._({required this.data}) : super._();
  @override
  FacilityIndex200Response rebuild(
    void Function(FacilityIndex200ResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  FacilityIndex200ResponseBuilder toBuilder() =>
      FacilityIndex200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FacilityIndex200Response && data == other.data;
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
      r'FacilityIndex200Response',
    )..add('data', data)).toString();
  }
}

class FacilityIndex200ResponseBuilder
    implements
        Builder<FacilityIndex200Response, FacilityIndex200ResponseBuilder> {
  _$FacilityIndex200Response? _$v;

  ListBuilder<FacilityResource>? _data;
  ListBuilder<FacilityResource> get data =>
      _$this._data ??= ListBuilder<FacilityResource>();
  set data(ListBuilder<FacilityResource>? data) => _$this._data = data;

  FacilityIndex200ResponseBuilder() {
    FacilityIndex200Response._defaults(this);
  }

  FacilityIndex200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FacilityIndex200Response other) {
    _$v = other as _$FacilityIndex200Response;
  }

  @override
  void update(void Function(FacilityIndex200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FacilityIndex200Response build() => _build();

  _$FacilityIndex200Response _build() {
    _$FacilityIndex200Response _$result;
    try {
      _$result = _$v ?? _$FacilityIndex200Response._(data: data.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'FacilityIndex200Response',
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
