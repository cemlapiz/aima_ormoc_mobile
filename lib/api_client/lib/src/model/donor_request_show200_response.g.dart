// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donor_request_show200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DonorRequestShow200Response extends DonorRequestShow200Response {
  @override
  final DonorRequestResource data;

  factory _$DonorRequestShow200Response([
    void Function(DonorRequestShow200ResponseBuilder)? updates,
  ]) => (DonorRequestShow200ResponseBuilder()..update(updates))._build();

  _$DonorRequestShow200Response._({required this.data}) : super._();
  @override
  DonorRequestShow200Response rebuild(
    void Function(DonorRequestShow200ResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  DonorRequestShow200ResponseBuilder toBuilder() =>
      DonorRequestShow200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DonorRequestShow200Response && data == other.data;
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
      r'DonorRequestShow200Response',
    )..add('data', data)).toString();
  }
}

class DonorRequestShow200ResponseBuilder
    implements
        Builder<
          DonorRequestShow200Response,
          DonorRequestShow200ResponseBuilder
        > {
  _$DonorRequestShow200Response? _$v;

  DonorRequestResourceBuilder? _data;
  DonorRequestResourceBuilder get data =>
      _$this._data ??= DonorRequestResourceBuilder();
  set data(DonorRequestResourceBuilder? data) => _$this._data = data;

  DonorRequestShow200ResponseBuilder() {
    DonorRequestShow200Response._defaults(this);
  }

  DonorRequestShow200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DonorRequestShow200Response other) {
    _$v = other as _$DonorRequestShow200Response;
  }

  @override
  void update(void Function(DonorRequestShow200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DonorRequestShow200Response build() => _build();

  _$DonorRequestShow200Response _build() {
    _$DonorRequestShow200Response _$result;
    try {
      _$result = _$v ?? _$DonorRequestShow200Response._(data: data.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'DonorRequestShow200Response',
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
