// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_verify403_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AuthVerify403ResponseMessageEnum
_$authVerify403ResponseMessageEnum_thisAccountCanNoLongerSignInPeriod =
    const AuthVerify403ResponseMessageEnum._(
      'thisAccountCanNoLongerSignInPeriod',
    );

AuthVerify403ResponseMessageEnum _$authVerify403ResponseMessageEnumValueOf(
  String name,
) {
  switch (name) {
    case 'thisAccountCanNoLongerSignInPeriod':
      return _$authVerify403ResponseMessageEnum_thisAccountCanNoLongerSignInPeriod;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AuthVerify403ResponseMessageEnum>
_$authVerify403ResponseMessageEnumValues =
    BuiltSet<AuthVerify403ResponseMessageEnum>(
      const <AuthVerify403ResponseMessageEnum>[
        _$authVerify403ResponseMessageEnum_thisAccountCanNoLongerSignInPeriod,
      ],
    );

Serializer<AuthVerify403ResponseMessageEnum>
_$authVerify403ResponseMessageEnumSerializer =
    _$AuthVerify403ResponseMessageEnumSerializer();

class _$AuthVerify403ResponseMessageEnumSerializer
    implements PrimitiveSerializer<AuthVerify403ResponseMessageEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'thisAccountCanNoLongerSignInPeriod': 'This account can no longer sign in.',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'This account can no longer sign in.': 'thisAccountCanNoLongerSignInPeriod',
  };

  @override
  final Iterable<Type> types = const <Type>[AuthVerify403ResponseMessageEnum];
  @override
  final String wireName = 'AuthVerify403ResponseMessageEnum';

  @override
  Object serialize(
    Serializers serializers,
    AuthVerify403ResponseMessageEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  AuthVerify403ResponseMessageEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => AuthVerify403ResponseMessageEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$AuthVerify403Response extends AuthVerify403Response {
  @override
  final AuthVerify403ResponseMessageEnum message;

  factory _$AuthVerify403Response([
    void Function(AuthVerify403ResponseBuilder)? updates,
  ]) => (AuthVerify403ResponseBuilder()..update(updates))._build();

  _$AuthVerify403Response._({required this.message}) : super._();
  @override
  AuthVerify403Response rebuild(
    void Function(AuthVerify403ResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  AuthVerify403ResponseBuilder toBuilder() =>
      AuthVerify403ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AuthVerify403Response && message == other.message;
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
      r'AuthVerify403Response',
    )..add('message', message)).toString();
  }
}

class AuthVerify403ResponseBuilder
    implements Builder<AuthVerify403Response, AuthVerify403ResponseBuilder> {
  _$AuthVerify403Response? _$v;

  AuthVerify403ResponseMessageEnum? _message;
  AuthVerify403ResponseMessageEnum? get message => _$this._message;
  set message(AuthVerify403ResponseMessageEnum? message) =>
      _$this._message = message;

  AuthVerify403ResponseBuilder() {
    AuthVerify403Response._defaults(this);
  }

  AuthVerify403ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _message = $v.message;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AuthVerify403Response other) {
    _$v = other as _$AuthVerify403Response;
  }

  @override
  void update(void Function(AuthVerify403ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AuthVerify403Response build() => _build();

  _$AuthVerify403Response _build() {
    final _$result =
        _$v ??
        _$AuthVerify403Response._(
          message: BuiltValueNullFieldError.checkNotNull(
            message,
            r'AuthVerify403Response',
            'message',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
