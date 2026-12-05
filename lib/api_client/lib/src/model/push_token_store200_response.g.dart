// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'push_token_store200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const PushTokenStore200ResponseMessageEnum
_$pushTokenStore200ResponseMessageEnum_pushNotificationsAreOnForThisDevicePeriod =
    const PushTokenStore200ResponseMessageEnum._(
      'pushNotificationsAreOnForThisDevicePeriod',
    );

PushTokenStore200ResponseMessageEnum
_$pushTokenStore200ResponseMessageEnumValueOf(String name) {
  switch (name) {
    case 'pushNotificationsAreOnForThisDevicePeriod':
      return _$pushTokenStore200ResponseMessageEnum_pushNotificationsAreOnForThisDevicePeriod;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<PushTokenStore200ResponseMessageEnum>
_$pushTokenStore200ResponseMessageEnumValues =
    BuiltSet<PushTokenStore200ResponseMessageEnum>(const <
      PushTokenStore200ResponseMessageEnum
    >[
      _$pushTokenStore200ResponseMessageEnum_pushNotificationsAreOnForThisDevicePeriod,
    ]);

Serializer<PushTokenStore200ResponseMessageEnum>
_$pushTokenStore200ResponseMessageEnumSerializer =
    _$PushTokenStore200ResponseMessageEnumSerializer();

class _$PushTokenStore200ResponseMessageEnumSerializer
    implements PrimitiveSerializer<PushTokenStore200ResponseMessageEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'pushNotificationsAreOnForThisDevicePeriod':
        'Push notifications are on for this device.',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'Push notifications are on for this device.':
        'pushNotificationsAreOnForThisDevicePeriod',
  };

  @override
  final Iterable<Type> types = const <Type>[
    PushTokenStore200ResponseMessageEnum,
  ];
  @override
  final String wireName = 'PushTokenStore200ResponseMessageEnum';

  @override
  Object serialize(
    Serializers serializers,
    PushTokenStore200ResponseMessageEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  PushTokenStore200ResponseMessageEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => PushTokenStore200ResponseMessageEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$PushTokenStore200Response extends PushTokenStore200Response {
  @override
  final PushTokenStore200ResponseMessageEnum message;

  factory _$PushTokenStore200Response([
    void Function(PushTokenStore200ResponseBuilder)? updates,
  ]) => (PushTokenStore200ResponseBuilder()..update(updates))._build();

  _$PushTokenStore200Response._({required this.message}) : super._();
  @override
  PushTokenStore200Response rebuild(
    void Function(PushTokenStore200ResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PushTokenStore200ResponseBuilder toBuilder() =>
      PushTokenStore200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PushTokenStore200Response && message == other.message;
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
      r'PushTokenStore200Response',
    )..add('message', message)).toString();
  }
}

class PushTokenStore200ResponseBuilder
    implements
        Builder<PushTokenStore200Response, PushTokenStore200ResponseBuilder> {
  _$PushTokenStore200Response? _$v;

  PushTokenStore200ResponseMessageEnum? _message;
  PushTokenStore200ResponseMessageEnum? get message => _$this._message;
  set message(PushTokenStore200ResponseMessageEnum? message) =>
      _$this._message = message;

  PushTokenStore200ResponseBuilder() {
    PushTokenStore200Response._defaults(this);
  }

  PushTokenStore200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _message = $v.message;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PushTokenStore200Response other) {
    _$v = other as _$PushTokenStore200Response;
  }

  @override
  void update(void Function(PushTokenStore200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PushTokenStore200Response build() => _build();

  _$PushTokenStore200Response _build() {
    final _$result =
        _$v ??
        _$PushTokenStore200Response._(
          message: BuiltValueNullFieldError.checkNotNull(
            message,
            r'PushTokenStore200Response',
            'message',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
