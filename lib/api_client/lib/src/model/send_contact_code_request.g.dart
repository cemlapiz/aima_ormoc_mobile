// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_contact_code_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SendContactCodeRequest extends SendContactCodeRequest {
  @override
  final String contact;
  @override
  final String password;

  factory _$SendContactCodeRequest([
    void Function(SendContactCodeRequestBuilder)? updates,
  ]) => (SendContactCodeRequestBuilder()..update(updates))._build();

  _$SendContactCodeRequest._({required this.contact, required this.password})
    : super._();
  @override
  SendContactCodeRequest rebuild(
    void Function(SendContactCodeRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  SendContactCodeRequestBuilder toBuilder() =>
      SendContactCodeRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SendContactCodeRequest &&
        contact == other.contact &&
        password == other.password;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, contact.hashCode);
    _$hash = $jc(_$hash, password.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SendContactCodeRequest')
          ..add('contact', contact)
          ..add('password', password))
        .toString();
  }
}

class SendContactCodeRequestBuilder
    implements Builder<SendContactCodeRequest, SendContactCodeRequestBuilder> {
  _$SendContactCodeRequest? _$v;

  String? _contact;
  String? get contact => _$this._contact;
  set contact(String? contact) => _$this._contact = contact;

  String? _password;
  String? get password => _$this._password;
  set password(String? password) => _$this._password = password;

  SendContactCodeRequestBuilder() {
    SendContactCodeRequest._defaults(this);
  }

  SendContactCodeRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _contact = $v.contact;
      _password = $v.password;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SendContactCodeRequest other) {
    _$v = other as _$SendContactCodeRequest;
  }

  @override
  void update(void Function(SendContactCodeRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SendContactCodeRequest build() => _build();

  _$SendContactCodeRequest _build() {
    final _$result =
        _$v ??
        _$SendContactCodeRequest._(
          contact: BuiltValueNullFieldError.checkNotNull(
            contact,
            r'SendContactCodeRequest',
            'contact',
          ),
          password: BuiltValueNullFieldError.checkNotNull(
            password,
            r'SendContactCodeRequest',
            'password',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
