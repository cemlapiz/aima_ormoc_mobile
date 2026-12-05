// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'blood_drive_index200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BloodDriveIndex200Response extends BloodDriveIndex200Response {
  @override
  final BuiltList<DriveResource> data;

  factory _$BloodDriveIndex200Response([
    void Function(BloodDriveIndex200ResponseBuilder)? updates,
  ]) => (BloodDriveIndex200ResponseBuilder()..update(updates))._build();

  _$BloodDriveIndex200Response._({required this.data}) : super._();
  @override
  BloodDriveIndex200Response rebuild(
    void Function(BloodDriveIndex200ResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BloodDriveIndex200ResponseBuilder toBuilder() =>
      BloodDriveIndex200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BloodDriveIndex200Response && data == other.data;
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
      r'BloodDriveIndex200Response',
    )..add('data', data)).toString();
  }
}

class BloodDriveIndex200ResponseBuilder
    implements
        Builder<BloodDriveIndex200Response, BloodDriveIndex200ResponseBuilder> {
  _$BloodDriveIndex200Response? _$v;

  ListBuilder<DriveResource>? _data;
  ListBuilder<DriveResource> get data =>
      _$this._data ??= ListBuilder<DriveResource>();
  set data(ListBuilder<DriveResource>? data) => _$this._data = data;

  BloodDriveIndex200ResponseBuilder() {
    BloodDriveIndex200Response._defaults(this);
  }

  BloodDriveIndex200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BloodDriveIndex200Response other) {
    _$v = other as _$BloodDriveIndex200Response;
  }

  @override
  void update(void Function(BloodDriveIndex200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BloodDriveIndex200Response build() => _build();

  _$BloodDriveIndex200Response _build() {
    _$BloodDriveIndex200Response _$result;
    try {
      _$result = _$v ?? _$BloodDriveIndex200Response._(data: data.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'BloodDriveIndex200Response',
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
