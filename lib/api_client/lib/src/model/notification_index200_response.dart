//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:aima_api_client/src/model/notification_index200_response_data_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'notification_index200_response.g.dart';

/// NotificationIndex200Response
///
/// Properties:
/// * [data] 
@BuiltValue()
abstract class NotificationIndex200Response implements Built<NotificationIndex200Response, NotificationIndex200ResponseBuilder> {
  @BuiltValueField(wireName: r'data')
  BuiltList<NotificationIndex200ResponseDataInner> get data;

  NotificationIndex200Response._();

  factory NotificationIndex200Response([void updates(NotificationIndex200ResponseBuilder b)]) = _$NotificationIndex200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(NotificationIndex200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<NotificationIndex200Response> get serializer => _$NotificationIndex200ResponseSerializer();
}

class _$NotificationIndex200ResponseSerializer implements PrimitiveSerializer<NotificationIndex200Response> {
  @override
  final Iterable<Type> types = const [NotificationIndex200Response, _$NotificationIndex200Response];

  @override
  final String wireName = r'NotificationIndex200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    NotificationIndex200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'data';
    yield serializers.serialize(
      object.data,
      specifiedType: const FullType(BuiltList, [FullType(NotificationIndex200ResponseDataInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    NotificationIndex200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required NotificationIndex200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(NotificationIndex200ResponseDataInner)]),
          ) as BuiltList<NotificationIndex200ResponseDataInner>;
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
  NotificationIndex200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = NotificationIndex200ResponseBuilder();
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


