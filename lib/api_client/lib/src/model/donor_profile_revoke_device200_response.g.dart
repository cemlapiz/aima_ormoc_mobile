// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donor_profile_revoke_device200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const DonorProfileRevokeDevice200ResponseMessageEnum
_$donorProfileRevokeDevice200ResponseMessageEnum_deviceAccessRevokedSuccessfullyPeriod =
    const DonorProfileRevokeDevice200ResponseMessageEnum._(
      'deviceAccessRevokedSuccessfullyPeriod',
    );

DonorProfileRevokeDevice200ResponseMessageEnum
_$donorProfileRevokeDevice200ResponseMessageEnumValueOf(String name) {
  switch (name) {
    case 'deviceAccessRevokedSuccessfullyPeriod':
      return _$donorProfileRevokeDevice200ResponseMessageEnum_deviceAccessRevokedSuccessfullyPeriod;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<DonorProfileRevokeDevice200ResponseMessageEnum>
_$donorProfileRevokeDevice200ResponseMessageEnumValues =
    BuiltSet<DonorProfileRevokeDevice200ResponseMessageEnum>(const <
      DonorProfileRevokeDevice200ResponseMessageEnum
    >[
      _$donorProfileRevokeDevice200ResponseMessageEnum_deviceAccessRevokedSuccessfullyPeriod,
    ]);

Serializer<DonorProfileRevokeDevice200ResponseMessageEnum>
_$donorProfileRevokeDevice200ResponseMessageEnumSerializer =
    _$DonorProfileRevokeDevice200ResponseMessageEnumSerializer();

class _$DonorProfileRevokeDevice200ResponseMessageEnumSerializer
    implements
        PrimitiveSerializer<DonorProfileRevokeDevice200ResponseMessageEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'deviceAccessRevokedSuccessfullyPeriod':
        'Device access revoked successfully.',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'Device access revoked successfully.':
        'deviceAccessRevokedSuccessfullyPeriod',
  };

  @override
  final Iterable<Type> types = const <Type>[
    DonorProfileRevokeDevice200ResponseMessageEnum,
  ];
  @override
  final String wireName = 'DonorProfileRevokeDevice200ResponseMessageEnum';

  @override
  Object serialize(
    Serializers serializers,
    DonorProfileRevokeDevice200ResponseMessageEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  DonorProfileRevokeDevice200ResponseMessageEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => DonorProfileRevokeDevice200ResponseMessageEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$DonorProfileRevokeDevice200Response
    extends DonorProfileRevokeDevice200Response {
  @override
  final DonorProfileRevokeDevice200ResponseMessageEnum message;

  factory _$DonorProfileRevokeDevice200Response([
    void Function(DonorProfileRevokeDevice200ResponseBuilder)? updates,
  ]) =>
      (DonorProfileRevokeDevice200ResponseBuilder()..update(updates))._build();

  _$DonorProfileRevokeDevice200Response._({required this.message}) : super._();
  @override
  DonorProfileRevokeDevice200Response rebuild(
    void Function(DonorProfileRevokeDevice200ResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  DonorProfileRevokeDevice200ResponseBuilder toBuilder() =>
      DonorProfileRevokeDevice200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DonorProfileRevokeDevice200Response &&
        message == other.message;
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
      r'DonorProfileRevokeDevice200Response',
    )..add('message', message)).toString();
  }
}

class DonorProfileRevokeDevice200ResponseBuilder
    implements
        Builder<
          DonorProfileRevokeDevice200Response,
          DonorProfileRevokeDevice200ResponseBuilder
        > {
  _$DonorProfileRevokeDevice200Response? _$v;

  DonorProfileRevokeDevice200ResponseMessageEnum? _message;
  DonorProfileRevokeDevice200ResponseMessageEnum? get message =>
      _$this._message;
  set message(DonorProfileRevokeDevice200ResponseMessageEnum? message) =>
      _$this._message = message;

  DonorProfileRevokeDevice200ResponseBuilder() {
    DonorProfileRevokeDevice200Response._defaults(this);
  }

  DonorProfileRevokeDevice200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _message = $v.message;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DonorProfileRevokeDevice200Response other) {
    _$v = other as _$DonorProfileRevokeDevice200Response;
  }

  @override
  void update(
    void Function(DonorProfileRevokeDevice200ResponseBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  DonorProfileRevokeDevice200Response build() => _build();

  _$DonorProfileRevokeDevice200Response _build() {
    final _$result =
        _$v ??
        _$DonorProfileRevokeDevice200Response._(
          message: BuiltValueNullFieldError.checkNotNull(
            message,
            r'DonorProfileRevokeDevice200Response',
            'message',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
