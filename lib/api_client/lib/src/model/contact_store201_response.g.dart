// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_store201_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ContactStore201Response extends ContactStore201Response {
  @override
  final ContactResource data;

  factory _$ContactStore201Response([
    void Function(ContactStore201ResponseBuilder)? updates,
  ]) => (ContactStore201ResponseBuilder()..update(updates))._build();

  _$ContactStore201Response._({required this.data}) : super._();
  @override
  ContactStore201Response rebuild(
    void Function(ContactStore201ResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ContactStore201ResponseBuilder toBuilder() =>
      ContactStore201ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ContactStore201Response && data == other.data;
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
      r'ContactStore201Response',
    )..add('data', data)).toString();
  }
}

class ContactStore201ResponseBuilder
    implements
        Builder<ContactStore201Response, ContactStore201ResponseBuilder> {
  _$ContactStore201Response? _$v;

  ContactResourceBuilder? _data;
  ContactResourceBuilder get data => _$this._data ??= ContactResourceBuilder();
  set data(ContactResourceBuilder? data) => _$this._data = data;

  ContactStore201ResponseBuilder() {
    ContactStore201Response._defaults(this);
  }

  ContactStore201ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ContactStore201Response other) {
    _$v = other as _$ContactStore201Response;
  }

  @override
  void update(void Function(ContactStore201ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ContactStore201Response build() => _build();

  _$ContactStore201Response _build() {
    _$ContactStore201Response _$result;
    try {
      _$result = _$v ?? _$ContactStore201Response._(data: data.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ContactStore201Response',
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
