// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_update200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ContactUpdate200Response extends ContactUpdate200Response {
  @override
  final ContactResource data;

  factory _$ContactUpdate200Response([
    void Function(ContactUpdate200ResponseBuilder)? updates,
  ]) => (ContactUpdate200ResponseBuilder()..update(updates))._build();

  _$ContactUpdate200Response._({required this.data}) : super._();
  @override
  ContactUpdate200Response rebuild(
    void Function(ContactUpdate200ResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ContactUpdate200ResponseBuilder toBuilder() =>
      ContactUpdate200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ContactUpdate200Response && data == other.data;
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
      r'ContactUpdate200Response',
    )..add('data', data)).toString();
  }
}

class ContactUpdate200ResponseBuilder
    implements
        Builder<ContactUpdate200Response, ContactUpdate200ResponseBuilder> {
  _$ContactUpdate200Response? _$v;

  ContactResourceBuilder? _data;
  ContactResourceBuilder get data => _$this._data ??= ContactResourceBuilder();
  set data(ContactResourceBuilder? data) => _$this._data = data;

  ContactUpdate200ResponseBuilder() {
    ContactUpdate200Response._defaults(this);
  }

  ContactUpdate200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ContactUpdate200Response other) {
    _$v = other as _$ContactUpdate200Response;
  }

  @override
  void update(void Function(ContactUpdate200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ContactUpdate200Response build() => _build();

  _$ContactUpdate200Response _build() {
    _$ContactUpdate200Response _$result;
    try {
      _$result = _$v ?? _$ContactUpdate200Response._(data: data.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ContactUpdate200Response',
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
