// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_session_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AuthSessionResourceTokenTypeEnum
_$authSessionResourceTokenTypeEnum_bearer =
    const AuthSessionResourceTokenTypeEnum._('bearer');

AuthSessionResourceTokenTypeEnum _$authSessionResourceTokenTypeEnumValueOf(
  String name,
) {
  switch (name) {
    case 'bearer':
      return _$authSessionResourceTokenTypeEnum_bearer;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AuthSessionResourceTokenTypeEnum>
_$authSessionResourceTokenTypeEnumValues =
    BuiltSet<AuthSessionResourceTokenTypeEnum>(
      const <AuthSessionResourceTokenTypeEnum>[
        _$authSessionResourceTokenTypeEnum_bearer,
      ],
    );

Serializer<AuthSessionResourceTokenTypeEnum>
_$authSessionResourceTokenTypeEnumSerializer =
    _$AuthSessionResourceTokenTypeEnumSerializer();

class _$AuthSessionResourceTokenTypeEnumSerializer
    implements PrimitiveSerializer<AuthSessionResourceTokenTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'bearer': 'Bearer',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'Bearer': 'bearer',
  };

  @override
  final Iterable<Type> types = const <Type>[AuthSessionResourceTokenTypeEnum];
  @override
  final String wireName = 'AuthSessionResourceTokenTypeEnum';

  @override
  Object serialize(
    Serializers serializers,
    AuthSessionResourceTokenTypeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  AuthSessionResourceTokenTypeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => AuthSessionResourceTokenTypeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$AuthSessionResource extends AuthSessionResource {
  @override
  final String accessToken;
  @override
  final AuthSessionResourceTokenTypeEnum tokenType;
  @override
  final DonorUserResource user;

  factory _$AuthSessionResource([
    void Function(AuthSessionResourceBuilder)? updates,
  ]) => (AuthSessionResourceBuilder()..update(updates))._build();

  _$AuthSessionResource._({
    required this.accessToken,
    required this.tokenType,
    required this.user,
  }) : super._();
  @override
  AuthSessionResource rebuild(
    void Function(AuthSessionResourceBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  AuthSessionResourceBuilder toBuilder() =>
      AuthSessionResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AuthSessionResource &&
        accessToken == other.accessToken &&
        tokenType == other.tokenType &&
        user == other.user;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, accessToken.hashCode);
    _$hash = $jc(_$hash, tokenType.hashCode);
    _$hash = $jc(_$hash, user.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AuthSessionResource')
          ..add('accessToken', accessToken)
          ..add('tokenType', tokenType)
          ..add('user', user))
        .toString();
  }
}

class AuthSessionResourceBuilder
    implements Builder<AuthSessionResource, AuthSessionResourceBuilder> {
  _$AuthSessionResource? _$v;

  String? _accessToken;
  String? get accessToken => _$this._accessToken;
  set accessToken(String? accessToken) => _$this._accessToken = accessToken;

  AuthSessionResourceTokenTypeEnum? _tokenType;
  AuthSessionResourceTokenTypeEnum? get tokenType => _$this._tokenType;
  set tokenType(AuthSessionResourceTokenTypeEnum? tokenType) =>
      _$this._tokenType = tokenType;

  DonorUserResourceBuilder? _user;
  DonorUserResourceBuilder get user =>
      _$this._user ??= DonorUserResourceBuilder();
  set user(DonorUserResourceBuilder? user) => _$this._user = user;

  AuthSessionResourceBuilder() {
    AuthSessionResource._defaults(this);
  }

  AuthSessionResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _accessToken = $v.accessToken;
      _tokenType = $v.tokenType;
      _user = $v.user.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AuthSessionResource other) {
    _$v = other as _$AuthSessionResource;
  }

  @override
  void update(void Function(AuthSessionResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AuthSessionResource build() => _build();

  _$AuthSessionResource _build() {
    _$AuthSessionResource _$result;
    try {
      _$result =
          _$v ??
          _$AuthSessionResource._(
            accessToken: BuiltValueNullFieldError.checkNotNull(
              accessToken,
              r'AuthSessionResource',
              'accessToken',
            ),
            tokenType: BuiltValueNullFieldError.checkNotNull(
              tokenType,
              r'AuthSessionResource',
              'tokenType',
            ),
            user: user.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'user';
        user.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'AuthSessionResource',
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
