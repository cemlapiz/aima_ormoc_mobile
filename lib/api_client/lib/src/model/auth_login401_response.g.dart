// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_login401_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AuthLogin401ResponseMessageEnum
_$authLogin401ResponseMessageEnum_invalidEmailOrPasswordPeriod =
    const AuthLogin401ResponseMessageEnum._('invalidEmailOrPasswordPeriod');

AuthLogin401ResponseMessageEnum _$authLogin401ResponseMessageEnumValueOf(
  String name,
) {
  switch (name) {
    case 'invalidEmailOrPasswordPeriod':
      return _$authLogin401ResponseMessageEnum_invalidEmailOrPasswordPeriod;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AuthLogin401ResponseMessageEnum>
_$authLogin401ResponseMessageEnumValues =
    BuiltSet<AuthLogin401ResponseMessageEnum>(
      const <AuthLogin401ResponseMessageEnum>[
        _$authLogin401ResponseMessageEnum_invalidEmailOrPasswordPeriod,
      ],
    );

Serializer<AuthLogin401ResponseMessageEnum>
_$authLogin401ResponseMessageEnumSerializer =
    _$AuthLogin401ResponseMessageEnumSerializer();

class _$AuthLogin401ResponseMessageEnumSerializer
    implements PrimitiveSerializer<AuthLogin401ResponseMessageEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'invalidEmailOrPasswordPeriod': 'Invalid email or password.',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'Invalid email or password.': 'invalidEmailOrPasswordPeriod',
  };

  @override
  final Iterable<Type> types = const <Type>[AuthLogin401ResponseMessageEnum];
  @override
  final String wireName = 'AuthLogin401ResponseMessageEnum';

  @override
  Object serialize(
    Serializers serializers,
    AuthLogin401ResponseMessageEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  AuthLogin401ResponseMessageEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => AuthLogin401ResponseMessageEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$AuthLogin401Response extends AuthLogin401Response {
  @override
  final AuthLogin401ResponseMessageEnum message;

  factory _$AuthLogin401Response([
    void Function(AuthLogin401ResponseBuilder)? updates,
  ]) => (AuthLogin401ResponseBuilder()..update(updates))._build();

  _$AuthLogin401Response._({required this.message}) : super._();
  @override
  AuthLogin401Response rebuild(
    void Function(AuthLogin401ResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  AuthLogin401ResponseBuilder toBuilder() =>
      AuthLogin401ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AuthLogin401Response && message == other.message;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'AuthLogin401Response',
    )..add('message', message)).toString();
  }
}

class AuthLogin401ResponseBuilder
    implements Builder<AuthLogin401Response, AuthLogin401ResponseBuilder> {
  _$AuthLogin401Response? _$v;

  AuthLogin401ResponseMessageEnum? _message;
  AuthLogin401ResponseMessageEnum? get message => _$this._message;
  set message(AuthLogin401ResponseMessageEnum? message) =>
      _$this._message = message;

  AuthLogin401ResponseBuilder() {
    AuthLogin401Response._defaults(this);
  }

  AuthLogin401ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _message = $v.message;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AuthLogin401Response other) {
    _$v = other as _$AuthLogin401Response;
  }

  @override
  void update(void Function(AuthLogin401ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AuthLogin401Response build() => _build();

  _$AuthLogin401Response _build() {
    final _$result =
        _$v ??
        _$AuthLogin401Response._(
          message: BuiltValueNullFieldError.checkNotNull(
            message,
            r'AuthLogin401Response',
            'message',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
