// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_challenge_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LoginChallengeResource extends LoginChallengeResource {
  @override
  final bool challengeRequired;
  @override
  final String otpReason;
  @override
  final String tempToken;

  factory _$LoginChallengeResource([
    void Function(LoginChallengeResourceBuilder)? updates,
  ]) => (LoginChallengeResourceBuilder()..update(updates))._build();

  _$LoginChallengeResource._({
    required this.challengeRequired,
    required this.otpReason,
    required this.tempToken,
  }) : super._();
  @override
  LoginChallengeResource rebuild(
    void Function(LoginChallengeResourceBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  LoginChallengeResourceBuilder toBuilder() =>
      LoginChallengeResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LoginChallengeResource &&
        challengeRequired == other.challengeRequired &&
        otpReason == other.otpReason &&
        tempToken == other.tempToken;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, challengeRequired.hashCode);
    _$hash = $jc(_$hash, otpReason.hashCode);
    _$hash = $jc(_$hash, tempToken.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LoginChallengeResource')
          ..add('challengeRequired', challengeRequired)
          ..add('otpReason', otpReason)
          ..add('tempToken', tempToken))
        .toString();
  }
}

class LoginChallengeResourceBuilder
    implements Builder<LoginChallengeResource, LoginChallengeResourceBuilder> {
  _$LoginChallengeResource? _$v;

  bool? _challengeRequired;
  bool? get challengeRequired => _$this._challengeRequired;
  set challengeRequired(bool? challengeRequired) =>
      _$this._challengeRequired = challengeRequired;

  String? _otpReason;
  String? get otpReason => _$this._otpReason;
  set otpReason(String? otpReason) => _$this._otpReason = otpReason;

  String? _tempToken;
  String? get tempToken => _$this._tempToken;
  set tempToken(String? tempToken) => _$this._tempToken = tempToken;

  LoginChallengeResourceBuilder() {
    LoginChallengeResource._defaults(this);
  }

  LoginChallengeResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _challengeRequired = $v.challengeRequired;
      _otpReason = $v.otpReason;
      _tempToken = $v.tempToken;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LoginChallengeResource other) {
    _$v = other as _$LoginChallengeResource;
  }

  @override
  void update(void Function(LoginChallengeResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LoginChallengeResource build() => _build();

  _$LoginChallengeResource _build() {
    final _$result =
        _$v ??
        _$LoginChallengeResource._(
          challengeRequired: BuiltValueNullFieldError.checkNotNull(
            challengeRequired,
            r'LoginChallengeResource',
            'challengeRequired',
          ),
          otpReason: BuiltValueNullFieldError.checkNotNull(
            otpReason,
            r'LoginChallengeResource',
            'otpReason',
          ),
          tempToken: BuiltValueNullFieldError.checkNotNull(
            tempToken,
            r'LoginChallengeResource',
            'tempToken',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
