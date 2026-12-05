//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:aima_api_client/src/model/update_notification_choices_request_groups.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'update_notification_choices_request.g.dart';

/// R6.4: switch groups of operational notices on or off. Only the groups the system has can be named; one not named is left as it was.
///
/// Properties:
/// * [groups] 
@BuiltValue()
abstract class UpdateNotificationChoicesRequest implements Built<UpdateNotificationChoicesRequest, UpdateNotificationChoicesRequestBuilder> {
  @BuiltValueField(wireName: r'groups')
  UpdateNotificationChoicesRequestGroups get groups;

  UpdateNotificationChoicesRequest._();

  factory UpdateNotificationChoicesRequest([void updates(UpdateNotificationChoicesRequestBuilder b)]) = _$UpdateNotificationChoicesRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UpdateNotificationChoicesRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UpdateNotificationChoicesRequest> get serializer => _$UpdateNotificationChoicesRequestSerializer();
}

class _$UpdateNotificationChoicesRequestSerializer implements PrimitiveSerializer<UpdateNotificationChoicesRequest> {
  @override
  final Iterable<Type> types = const [UpdateNotificationChoicesRequest, _$UpdateNotificationChoicesRequest];

  @override
  final String wireName = r'UpdateNotificationChoicesRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UpdateNotificationChoicesRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'groups';
    yield serializers.serialize(
      object.groups,
      specifiedType: const FullType(UpdateNotificationChoicesRequestGroups),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    UpdateNotificationChoicesRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UpdateNotificationChoicesRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'groups':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UpdateNotificationChoicesRequestGroups),
          ) as UpdateNotificationChoicesRequestGroups;
          result.groups.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  UpdateNotificationChoicesRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UpdateNotificationChoicesRequestBuilder();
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


