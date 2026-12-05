// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'blood_drive_show200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BloodDriveShow200Response extends BloodDriveShow200Response {
  @override
  final DriveResource data;

  factory _$BloodDriveShow200Response([
    void Function(BloodDriveShow200ResponseBuilder)? updates,
  ]) => (BloodDriveShow200ResponseBuilder()..update(updates))._build();

  _$BloodDriveShow200Response._({required this.data}) : super._();
  @override
  BloodDriveShow200Response rebuild(
    void Function(BloodDriveShow200ResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BloodDriveShow200ResponseBuilder toBuilder() =>
      BloodDriveShow200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BloodDriveShow200Response && data == other.data;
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
      r'BloodDriveShow200Response',
    )..add('data', data)).toString();
  }
}

class BloodDriveShow200ResponseBuilder
    implements
        Builder<BloodDriveShow200Response, BloodDriveShow200ResponseBuilder> {
  _$BloodDriveShow200Response? _$v;

  DriveResourceBuilder? _data;
  DriveResourceBuilder get data => _$this._data ??= DriveResourceBuilder();
  set data(DriveResourceBuilder? data) => _$this._data = data;

  BloodDriveShow200ResponseBuilder() {
    BloodDriveShow200Response._defaults(this);
  }

  BloodDriveShow200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BloodDriveShow200Response other) {
    _$v = other as _$BloodDriveShow200Response;
  }

  @override
  void update(void Function(BloodDriveShow200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BloodDriveShow200Response build() => _build();

  _$BloodDriveShow200Response _build() {
    _$BloodDriveShow200Response _$result;
    try {
      _$result = _$v ?? _$BloodDriveShow200Response._(data: data.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'BloodDriveShow200Response',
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
