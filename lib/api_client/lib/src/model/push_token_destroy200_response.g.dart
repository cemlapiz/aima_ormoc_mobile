// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'push_token_destroy200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const PushTokenDestroy200ResponseMessageEnum
_$pushTokenDestroy200ResponseMessageEnum_pushNotificationsAreOffForThisDevicePeriod =
    const PushTokenDestroy200ResponseMessageEnum._(
      'pushNotificationsAreOffForThisDevicePeriod',
    );

PushTokenDestroy200ResponseMessageEnum
_$pushTokenDestroy200ResponseMessageEnumValueOf(String name) {
  switch (name) {
    case 'pushNotificationsAreOffForThisDevicePeriod':
      return _$pushTokenDestroy200ResponseMessageEnum_pushNotificationsAreOffForThisDevicePeriod;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<PushTokenDestroy200ResponseMessageEnum>
_$pushTokenDestroy200ResponseMessageEnumValues =
    BuiltSet<PushTokenDestroy200ResponseMessageEnum>(const <
      PushTokenDestroy200ResponseMessageEnum
    >[
      _$pushTokenDestroy200ResponseMessageEnum_pushNotificationsAreOffForThisDevicePeriod,
    ]);

Serializer<PushTokenDestroy200ResponseMessageEnum>
_$pushTokenDestroy200ResponseMessageEnumSerializer =
    _$PushTokenDestroy200ResponseMessageEnumSerializer();

class _$PushTokenDestroy200ResponseMessageEnumSerializer
    implements PrimitiveSerializer<PushTokenDestroy200ResponseMessageEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'pushNotificationsAreOffForThisDevicePeriod':
        'Push notifications are off for this device.',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'Push notifications are off for this device.':
        'pushNotificationsAreOffForThisDevicePeriod',
  };

  @override
  final Iterable<Type> types = const <Type>[
    PushTokenDestroy200ResponseMessageEnum,
  ];
  @override
  final String wireName = 'PushTokenDestroy200ResponseMessageEnum';

  @override
  Object serialize(
    Serializers serializers,
    PushTokenDestroy200ResponseMessageEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  PushTokenDestroy200ResponseMessageEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => PushTokenDestroy200ResponseMessageEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$PushTokenDestroy200Response extends PushTokenDestroy200Response {
  @override
  final PushTokenDestroy200ResponseMessageEnum message;

  factory _$PushTokenDestroy200Response([
    void Function(PushTokenDestroy200ResponseBuilder)? updates,
  ]) => (PushTokenDestroy200ResponseBuilder()..update(updates))._build();

  _$PushTokenDestroy200Response._({required this.message}) : super._();
  @override
  PushTokenDestroy200Response rebuild(
    void Function(PushTokenDestroy200ResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PushTokenDestroy200ResponseBuilder toBuilder() =>
      PushTokenDestroy200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PushTokenDestroy200Response && message == other.message;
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
      r'PushTokenDestroy200Response',
    )..add('message', message)).toString();
  }
}

class PushTokenDestroy200ResponseBuilder
    implements
        Builder<
          PushTokenDestroy200Response,
          PushTokenDestroy200ResponseBuilder
        > {
  _$PushTokenDestroy200Response? _$v;

  PushTokenDestroy200ResponseMessageEnum? _message;
  PushTokenDestroy200ResponseMessageEnum? get message => _$this._message;
  set message(PushTokenDestroy200ResponseMessageEnum? message) =>
      _$this._message = message;

  PushTokenDestroy200ResponseBuilder() {
    PushTokenDestroy200Response._defaults(this);
  }

  PushTokenDestroy200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _message = $v.message;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PushTokenDestroy200Response other) {
    _$v = other as _$PushTokenDestroy200Response;
  }

  @override
  void update(void Function(PushTokenDestroy200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PushTokenDestroy200Response build() => _build();

  _$PushTokenDestroy200Response _build() {
    final _$result =
        _$v ??
        _$PushTokenDestroy200Response._(
          message: BuiltValueNullFieldError.checkNotNull(
            message,
            r'PushTokenDestroy200Response',
            'message',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
