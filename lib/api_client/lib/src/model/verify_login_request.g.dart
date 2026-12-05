// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_login_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$VerifyLoginRequest extends VerifyLoginRequest {
  @override
  final String tempToken;
  @override
  final String code;
  @override
  final String deviceId;

  factory _$VerifyLoginRequest([
    void Function(VerifyLoginRequestBuilder)? updates,
  ]) => (VerifyLoginRequestBuilder()..update(updates))._build();

  _$VerifyLoginRequest._({
    required this.tempToken,
    required this.code,
    required this.deviceId,
  }) : super._();
  @override
  VerifyLoginRequest rebuild(
    void Function(VerifyLoginRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  VerifyLoginRequestBuilder toBuilder() =>
      VerifyLoginRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is VerifyLoginRequest &&
        tempToken == other.tempToken &&
        code == other.code &&
        deviceId == other.deviceId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, tempToken.hashCode);
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, deviceId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'VerifyLoginRequest')
          ..add('tempToken', tempToken)
          ..add('code', code)
          ..add('deviceId', deviceId))
        .toString();
  }
}

class VerifyLoginRequestBuilder
    implements Builder<VerifyLoginRequest, VerifyLoginRequestBuilder> {
  _$VerifyLoginRequest? _$v;

  String? _tempToken;
  String? get tempToken => _$this._tempToken;
  set tempToken(String? tempToken) => _$this._tempToken = tempToken;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _deviceId;
  String? get deviceId => _$this._deviceId;
  set deviceId(String? deviceId) => _$this._deviceId = deviceId;

  VerifyLoginRequestBuilder() {
    VerifyLoginRequest._defaults(this);
  }

  VerifyLoginRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _tempToken = $v.tempToken;
      _code = $v.code;
      _deviceId = $v.deviceId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(VerifyLoginRequest other) {
    _$v = other as _$VerifyLoginRequest;
  }

  @override
  void update(void Function(VerifyLoginRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  VerifyLoginRequest build() => _build();

  _$VerifyLoginRequest _build() {
    final _$result =
        _$v ??
        _$VerifyLoginRequest._(
          tempToken: BuiltValueNullFieldError.checkNotNull(
            tempToken,
            r'VerifyLoginRequest',
            'tempToken',
          ),
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'VerifyLoginRequest',
            'code',
          ),
          deviceId: BuiltValueNullFieldError.checkNotNull(
            deviceId,
            r'VerifyLoginRequest',
            'deviceId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
