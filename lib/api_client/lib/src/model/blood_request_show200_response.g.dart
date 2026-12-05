// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'blood_request_show200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BloodRequestShow200Response extends BloodRequestShow200Response {
  @override
  final BloodRequestResource data;

  factory _$BloodRequestShow200Response([
    void Function(BloodRequestShow200ResponseBuilder)? updates,
  ]) => (BloodRequestShow200ResponseBuilder()..update(updates))._build();

  _$BloodRequestShow200Response._({required this.data}) : super._();
  @override
  BloodRequestShow200Response rebuild(
    void Function(BloodRequestShow200ResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BloodRequestShow200ResponseBuilder toBuilder() =>
      BloodRequestShow200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BloodRequestShow200Response && data == other.data;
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
      r'BloodRequestShow200Response',
    )..add('data', data)).toString();
  }
}

class BloodRequestShow200ResponseBuilder
    implements
        Builder<
          BloodRequestShow200Response,
          BloodRequestShow200ResponseBuilder
        > {
  _$BloodRequestShow200Response? _$v;

  BloodRequestResourceBuilder? _data;
  BloodRequestResourceBuilder get data =>
      _$this._data ??= BloodRequestResourceBuilder();
  set data(BloodRequestResourceBuilder? data) => _$this._data = data;

  BloodRequestShow200ResponseBuilder() {
    BloodRequestShow200Response._defaults(this);
  }

  BloodRequestShow200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BloodRequestShow200Response other) {
    _$v = other as _$BloodRequestShow200Response;
  }

  @override
  void update(void Function(BloodRequestShow200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BloodRequestShow200Response build() => _build();

  _$BloodRequestShow200Response _build() {
    _$BloodRequestShow200Response _$result;
    try {
      _$result = _$v ?? _$BloodRequestShow200Response._(data: data.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'BloodRequestShow200Response',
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
