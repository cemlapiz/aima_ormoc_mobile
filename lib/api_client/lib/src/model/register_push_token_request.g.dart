// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_push_token_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RegisterPushTokenRequest extends RegisterPushTokenRequest {
  @override
  final String token;

  factory _$RegisterPushTokenRequest([
    void Function(RegisterPushTokenRequestBuilder)? updates,
  ]) => (RegisterPushTokenRequestBuilder()..update(updates))._build();

  _$RegisterPushTokenRequest._({required this.token}) : super._();
  @override
  RegisterPushTokenRequest rebuild(
    void Function(RegisterPushTokenRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  RegisterPushTokenRequestBuilder toBuilder() =>
      RegisterPushTokenRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RegisterPushTokenRequest && token == other.token;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, token.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'RegisterPushTokenRequest',
    )..add('token', token)).toString();
  }
}

class RegisterPushTokenRequestBuilder
    implements
        Builder<RegisterPushTokenRequest, RegisterPushTokenRequestBuilder> {
  _$RegisterPushTokenRequest? _$v;

  String? _token;
  String? get token => _$this._token;
  set token(String? token) => _$this._token = token;

  RegisterPushTokenRequestBuilder() {
    RegisterPushTokenRequest._defaults(this);
  }

  RegisterPushTokenRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _token = $v.token;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RegisterPushTokenRequest other) {
    _$v = other as _$RegisterPushTokenRequest;
  }

  @override
  void update(void Function(RegisterPushTokenRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RegisterPushTokenRequest build() => _build();

  _$RegisterPushTokenRequest _build() {
    final _$result =
        _$v ??
        _$RegisterPushTokenRequest._(
          token: BuiltValueNullFieldError.checkNotNull(
            token,
            r'RegisterPushTokenRequest',
            'token',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
