//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'donor_profile_revoke_device200_response.g.dart';

/// DonorProfileRevokeDevice200Response
///
/// Properties:
/// * [message] 
@BuiltValue()
abstract class DonorProfileRevokeDevice200Response implements Built<DonorProfileRevokeDevice200Response, DonorProfileRevokeDevice200ResponseBuilder> {
  @BuiltValueField(wireName: r'message')
  DonorProfileRevokeDevice200ResponseMessageEnum get message;
  // enum messageEnum {  Device access revoked successfully.,  };

  DonorProfileRevokeDevice200Response._();

  factory DonorProfileRevokeDevice200Response([void updates(DonorProfileRevokeDevice200ResponseBuilder b)]) = _$DonorProfileRevokeDevice200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DonorProfileRevokeDevice200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DonorProfileRevokeDevice200Response> get serializer => _$DonorProfileRevokeDevice200ResponseSerializer();
}

class _$DonorProfileRevokeDevice200ResponseSerializer implements PrimitiveSerializer<DonorProfileRevokeDevice200Response> {
  @override
  final Iterable<Type> types = const [DonorProfileRevokeDevice200Response, _$DonorProfileRevokeDevice200Response];

  @override
  final String wireName = r'DonorProfileRevokeDevice200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DonorProfileRevokeDevice200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'message';
    yield serializers.serialize(
      object.message,
      specifiedType: const FullType(DonorProfileRevokeDevice200ResponseMessageEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DonorProfileRevokeDevice200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DonorProfileRevokeDevice200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DonorProfileRevokeDevice200ResponseMessageEnum),
          ) as DonorProfileRevokeDevice200ResponseMessageEnum;
          result.message = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DonorProfileRevokeDevice200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DonorProfileRevokeDevice200ResponseBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}


class DonorProfileRevokeDevice200ResponseMessageEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'Device access revoked successfully.')
  static const DonorProfileRevokeDevice200ResponseMessageEnum deviceAccessRevokedSuccessfullyPeriod = _$donorProfileRevokeDevice200ResponseMessageEnum_deviceAccessRevokedSuccessfullyPeriod;

  static Serializer<DonorProfileRevokeDevice200ResponseMessageEnum> get serializer => _$donorProfileRevokeDevice200ResponseMessageEnumSerializer;

  const DonorProfileRevokeDevice200ResponseMessageEnum._(String name): super(name);

  static BuiltSet<DonorProfileRevokeDevice200ResponseMessageEnum> get values => _$donorProfileRevokeDevice200ResponseMessageEnumValues;
  static DonorProfileRevokeDevice200ResponseMessageEnum valueOf(String name) => _$donorProfileRevokeDevice200ResponseMessageEnumValueOf(name);
}

