// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_index200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ContactIndex200Response extends ContactIndex200Response {
  @override
  final BuiltList<ContactResource> data;

  factory _$ContactIndex200Response([
    void Function(ContactIndex200ResponseBuilder)? updates,
  ]) => (ContactIndex200ResponseBuilder()..update(updates))._build();

  _$ContactIndex200Response._({required this.data}) : super._();
  @override
  ContactIndex200Response rebuild(
    void Function(ContactIndex200ResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ContactIndex200ResponseBuilder toBuilder() =>
      ContactIndex200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ContactIndex200Response && data == other.data;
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
      r'ContactIndex200Response',
    )..add('data', data)).toString();
  }
}

class ContactIndex200ResponseBuilder
    implements
        Builder<ContactIndex200Response, ContactIndex200ResponseBuilder> {
  _$ContactIndex200Response? _$v;

  ListBuilder<ContactResource>? _data;
  ListBuilder<ContactResource> get data =>
      _$this._data ??= ListBuilder<ContactResource>();
  set data(ListBuilder<ContactResource>? data) => _$this._data = data;

  ContactIndex200ResponseBuilder() {
    ContactIndex200Response._defaults(this);
  }

  ContactIndex200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ContactIndex200Response other) {
    _$v = other as _$ContactIndex200Response;
  }

  @override
  void update(void Function(ContactIndex200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ContactIndex200Response build() => _build();

  _$ContactIndex200Response _build() {
    _$ContactIndex200Response _$result;
    try {
      _$result = _$v ?? _$ContactIndex200Response._(data: data.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ContactIndex200Response',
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
