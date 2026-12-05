//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'notification_choices_resource_groups_inner.g.dart';

/// NotificationChoicesResourceGroupsInner
///
/// Properties:
/// * [key] 
/// * [label] 
/// * [description] 
/// * [enabled] 
@BuiltValue()
abstract class NotificationChoicesResourceGroupsInner implements Built<NotificationChoicesResourceGroupsInner, NotificationChoicesResourceGroupsInnerBuilder> {
  @BuiltValueField(wireName: r'key')
  String get key;

  @BuiltValueField(wireName: r'label')
  String get label;

  @BuiltValueField(wireName: r'description')
  String get description;

  @BuiltValueField(wireName: r'enabled')
  bool get enabled;

  NotificationChoicesResourceGroupsInner._();

  factory NotificationChoicesResourceGroupsInner([void updates(NotificationChoicesResourceGroupsInnerBuilder b)]) = _$NotificationChoicesResourceGroupsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(NotificationChoicesResourceGroupsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<NotificationChoicesResourceGroupsInner> get serializer => _$NotificationChoicesResourceGroupsInnerSerializer();
}

class _$NotificationChoicesResourceGroupsInnerSerializer implements PrimitiveSerializer<NotificationChoicesResourceGroupsInner> {
  @override
  final Iterable<Type> types = const [NotificationChoicesResourceGroupsInner, _$NotificationChoicesResourceGroupsInner];

  @override
  final String wireName = r'NotificationChoicesResourceGroupsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    NotificationChoicesResourceGroupsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'key';
    yield serializers.serialize(
      object.key,
      specifiedType: const FullType(String),
    );
    yield r'label';
    yield serializers.serialize(
      object.label,
      specifiedType: const FullType(String),
    );
    yield r'description';
    yield serializers.serialize(
      object.description,
      specifiedType: const FullType(String),
    );
    yield r'enabled';
    yield serializers.serialize(
      object.enabled,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    NotificationChoicesResourceGroupsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required NotificationChoicesResourceGroupsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'key':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.key = valueDes;
          break;
        case r'label':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.label = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.description = valueDes;
          break;
        case r'enabled':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.enabled = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  NotificationChoicesResourceGroupsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = NotificationChoicesResourceGroupsInnerBuilder();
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


