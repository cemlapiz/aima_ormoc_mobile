// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donor_profile_devices200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DonorProfileDevices200Response extends DonorProfileDevices200Response {
  @override
  final BuiltList<TrustedDeviceResource> data;

  factory _$DonorProfileDevices200Response([
    void Function(DonorProfileDevices200ResponseBuilder)? updates,
  ]) => (DonorProfileDevices200ResponseBuilder()..update(updates))._build();

  _$DonorProfileDevices200Response._({required this.data}) : super._();
  @override
  DonorProfileDevices200Response rebuild(
    void Function(DonorProfileDevices200ResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  DonorProfileDevices200ResponseBuilder toBuilder() =>
      DonorProfileDevices200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DonorProfileDevices200Response && data == other.data;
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
      r'DonorProfileDevices200Response',
    )..add('data', data)).toString();
  }
}

class DonorProfileDevices200ResponseBuilder
    implements
        Builder<
          DonorProfileDevices200Response,
          DonorProfileDevices200ResponseBuilder
        > {
  _$DonorProfileDevices200Response? _$v;

  ListBuilder<TrustedDeviceResource>? _data;
  ListBuilder<TrustedDeviceResource> get data =>
      _$this._data ??= ListBuilder<TrustedDeviceResource>();
  set data(ListBuilder<TrustedDeviceResource>? data) => _$this._data = data;

  DonorProfileDevices200ResponseBuilder() {
    DonorProfileDevices200Response._defaults(this);
  }

  DonorProfileDevices200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DonorProfileDevices200Response other) {
    _$v = other as _$DonorProfileDevices200Response;
  }

  @override
  void update(void Function(DonorProfileDevices200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DonorProfileDevices200Response build() => _build();

  _$DonorProfileDevices200Response _build() {
    _$DonorProfileDevices200Response _$result;
    try {
      _$result = _$v ?? _$DonorProfileDevices200Response._(data: data.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'DonorProfileDevices200Response',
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
