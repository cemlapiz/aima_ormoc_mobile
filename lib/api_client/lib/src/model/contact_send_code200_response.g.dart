// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_send_code200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ContactSendCode200Response extends ContactSendCode200Response {
  @override
  final ContactCodeSentResource data;

  factory _$ContactSendCode200Response([
    void Function(ContactSendCode200ResponseBuilder)? updates,
  ]) => (ContactSendCode200ResponseBuilder()..update(updates))._build();

  _$ContactSendCode200Response._({required this.data}) : super._();
  @override
  ContactSendCode200Response rebuild(
    void Function(ContactSendCode200ResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ContactSendCode200ResponseBuilder toBuilder() =>
      ContactSendCode200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ContactSendCode200Response && data == other.data;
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
      r'ContactSendCode200Response',
    )..add('data', data)).toString();
  }
}

class ContactSendCode200ResponseBuilder
    implements
        Builder<ContactSendCode200Response, ContactSendCode200ResponseBuilder> {
  _$ContactSendCode200Response? _$v;

  ContactCodeSentResourceBuilder? _data;
  ContactCodeSentResourceBuilder get data =>
      _$this._data ??= ContactCodeSentResourceBuilder();
  set data(ContactCodeSentResourceBuilder? data) => _$this._data = data;

  ContactSendCode200ResponseBuilder() {
    ContactSendCode200Response._defaults(this);
  }

  ContactSendCode200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ContactSendCode200Response other) {
    _$v = other as _$ContactSendCode200Response;
  }

  @override
  void update(void Function(ContactSendCode200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ContactSendCode200Response build() => _build();

  _$ContactSendCode200Response _build() {
    _$ContactSendCode200Response _$result;
    try {
      _$result = _$v ?? _$ContactSendCode200Response._(data: data.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ContactSendCode200Response',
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
