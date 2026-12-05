// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'password_reset_complete_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PasswordResetCompleteRequest extends PasswordResetCompleteRequest {
  @override
  final String proof;
  @override
  final String password;
  @override
  final String deviceId;
  @override
  final String passwordConfirmation;

  factory _$PasswordResetCompleteRequest([
    void Function(PasswordResetCompleteRequestBuilder)? updates,
  ]) => (PasswordResetCompleteRequestBuilder()..update(updates))._build();

  _$PasswordResetCompleteRequest._({
    required this.proof,
    required this.password,
    required this.deviceId,
    required this.passwordConfirmation,
  }) : super._();
  @override
  PasswordResetCompleteRequest rebuild(
    void Function(PasswordResetCompleteRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PasswordResetCompleteRequestBuilder toBuilder() =>
      PasswordResetCompleteRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PasswordResetCompleteRequest &&
        proof == other.proof &&
        password == other.password &&
        deviceId == other.deviceId &&
        passwordConfirmation == other.passwordConfirmation;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, proof.hashCode);
    _$hash = $jc(_$hash, password.hashCode);
    _$hash = $jc(_$hash, deviceId.hashCode);
    _$hash = $jc(_$hash, passwordConfirmation.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PasswordResetCompleteRequest')
          ..add('proof', proof)
          ..add('password', password)
          ..add('deviceId', deviceId)
          ..add('passwordConfirmation', passwordConfirmation))
        .toString();
  }
}

class PasswordResetCompleteRequestBuilder
    implements
        Builder<
          PasswordResetCompleteRequest,
          PasswordResetCompleteRequestBuilder
        > {
  _$PasswordResetCompleteRequest? _$v;

  String? _proof;
  String? get proof => _$this._proof;
  set proof(String? proof) => _$this._proof = proof;

  String? _password;
  String? get password => _$this._password;
  set password(String? password) => _$this._password = password;

  String? _deviceId;
  String? get deviceId => _$this._deviceId;
  set deviceId(String? deviceId) => _$this._deviceId = deviceId;

  String? _passwordConfirmation;
  String? get passwordConfirmation => _$this._passwordConfirmation;
  set passwordConfirmation(String? passwordConfirmation) =>
      _$this._passwordConfirmation = passwordConfirmation;

  PasswordResetCompleteRequestBuilder() {
    PasswordResetCompleteRequest._defaults(this);
  }

  PasswordResetCompleteRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _proof = $v.proof;
      _password = $v.password;
      _deviceId = $v.deviceId;
      _passwordConfirmation = $v.passwordConfirmation;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PasswordResetCompleteRequest other) {
    _$v = other as _$PasswordResetCompleteRequest;
  }

  @override
  void update(void Function(PasswordResetCompleteRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PasswordResetCompleteRequest build() => _build();

  _$PasswordResetCompleteRequest _build() {
    final _$result =
        _$v ??
        _$PasswordResetCompleteRequest._(
          proof: BuiltValueNullFieldError.checkNotNull(
            proof,
            r'PasswordResetCompleteRequest',
            'proof',
          ),
          password: BuiltValueNullFieldError.checkNotNull(
            password,
            r'PasswordResetCompleteRequest',
            'password',
          ),
          deviceId: BuiltValueNullFieldError.checkNotNull(
            deviceId,
            r'PasswordResetCompleteRequest',
            'deviceId',
          ),
          passwordConfirmation: BuiltValueNullFieldError.checkNotNull(
            passwordConfirmation,
            r'PasswordResetCompleteRequest',
            'passwordConfirmation',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
