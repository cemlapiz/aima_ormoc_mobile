//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:aima_api_client/src/model/notification_choices_resource_groups_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'notification_choices_resource.g.dart';

/// NotificationChoicesResource
///
/// Properties:
/// * [groups] - Display text in `label` and `description`; groups may be added, so `key` is a plain string.
/// * [breakUntil] - When the running break ends; null when there is none.
@BuiltValue()
abstract class NotificationChoicesResource implements Built<NotificationChoicesResource, NotificationChoicesResourceBuilder> {
  /// Display text in `label` and `description`; groups may be added, so `key` is a plain string.
  @BuiltValueField(wireName: r'groups')
  BuiltList<NotificationChoicesResourceGroupsInner> get groups;

  /// When the running break ends; null when there is none.
  @BuiltValueField(wireName: r'break_until')
  String? get breakUntil;

  NotificationChoicesResource._();

  factory NotificationChoicesResource([void updates(NotificationChoicesResourceBuilder b)]) = _$NotificationChoicesResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(NotificationChoicesResourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<NotificationChoicesResource> get serializer => _$NotificationChoicesResourceSerializer();
}

class _$NotificationChoicesResourceSerializer implements PrimitiveSerializer<NotificationChoicesResource> {
  @override
  final Iterable<Type> types = const [NotificationChoicesResource, _$NotificationChoicesResource];

  @override
  final String wireName = r'NotificationChoicesResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    NotificationChoicesResource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'groups';
    yield serializers.serialize(
      object.groups,
      specifiedType: const FullType(BuiltList, [FullType(NotificationChoicesResourceGroupsInner)]),
    );
    yield r'break_until';
    yield object.breakUntil == null ? null : serializers.serialize(
      object.breakUntil,
      specifiedType: const FullType.nullable(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    NotificationChoicesResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required NotificationChoicesResourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'groups':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(NotificationChoicesResourceGroupsInner)]),
          ) as BuiltList<NotificationChoicesResourceGroupsInner>;
          result.groups.replace(valueDes);
          break;
        case r'break_until':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.breakUntil = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  NotificationChoicesResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = NotificationChoicesResourceBuilder();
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


