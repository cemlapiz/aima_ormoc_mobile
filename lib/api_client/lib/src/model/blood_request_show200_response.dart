//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:aima_api_client/src/model/blood_request_resource.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'blood_request_show200_response.g.dart';

/// BloodRequestShow200Response
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class BloodRequestShow200Response implements Built<BloodRequestShow200Response, BloodRequestShow200ResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  BloodRequestResource get data;

  BloodRequestShow200Response._();

  factory BloodRequestShow200Response([void updates(BloodRequestShow200ResponseBuilder b)]) = _$BloodRequestShow200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BloodRequestShow200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BloodRequestShow200Response> get serializer => _$BloodRequestShow200ResponseSerializer();
}

class _$BloodRequestShow200ResponseSerializer implements PrimitiveSerializer<BloodRequestShow200Response> {
  @override
  final Iterable<Type> types = const [BloodRequestShow200Response, _$BloodRequestShow200Response];

  @override
  final String wireName = r'BloodRequestShow200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BloodRequestShow200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BloodRequestResource),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BloodRequestShow200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BloodRequestShow200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BloodRequestResource),
          ) as BloodRequestResource;
          result.data.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BloodRequestShow200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BloodRequestShow200ResponseBuilder();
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


