//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'update_notification_choices_request_groups.g.dart';

/// UpdateNotificationChoicesRequestGroups
///
/// Properties:
/// * [ELIGIBILITY] 
/// * [BLOOD_REQUESTS] 
/// * [DRIVE_ANNOUNCEMENTS] 
/// * [DRIVE_CHANGES] 
@BuiltValue()
abstract class UpdateNotificationChoicesRequestGroups implements Built<UpdateNotificationChoicesRequestGroups, UpdateNotificationChoicesRequestGroupsBuilder> {
  @BuiltValueField(wireName: r'ELIGIBILITY')
  bool get ELIGIBILITY;

  @BuiltValueField(wireName: r'BLOOD_REQUESTS')
  bool get BLOOD_REQUESTS;

  @BuiltValueField(wireName: r'DRIVE_ANNOUNCEMENTS')
  bool get DRIVE_ANNOUNCEMENTS;

  @BuiltValueField(wireName: r'DRIVE_CHANGES')
  bool get DRIVE_CHANGES;

  UpdateNotificationChoicesRequestGroups._();

  factory UpdateNotificationChoicesRequestGroups([void updates(UpdateNotificationChoicesRequestGroupsBuilder b)]) = _$UpdateNotificationChoicesRequestGroups;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UpdateNotificationChoicesRequestGroupsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UpdateNotificationChoicesRequestGroups> get serializer => _$UpdateNotificationChoicesRequestGroupsSerializer();
}

class _$UpdateNotificationChoicesRequestGroupsSerializer implements PrimitiveSerializer<UpdateNotificationChoicesRequestGroups> {
  @override
  final Iterable<Type> types = const [UpdateNotificationChoicesRequestGroups, _$UpdateNotificationChoicesRequestGroups];

  @override
  final String wireName = r'UpdateNotificationChoicesRequestGroups';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UpdateNotificationChoicesRequestGroups object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ELIGIBILITY';
    yield serializers.serialize(
      object.ELIGIBILITY,
      specifiedType: const FullType(bool),
    );
    yield r'BLOOD_REQUESTS';
    yield serializers.serialize(
      object.BLOOD_REQUESTS,
      specifiedType: const FullType(bool),
    );
    yield r'DRIVE_ANNOUNCEMENTS';
    yield serializers.serialize(
      object.DRIVE_ANNOUNCEMENTS,
      specifiedType: const FullType(bool),
    );
    yield r'DRIVE_CHANGES';
    yield serializers.serialize(
      object.DRIVE_CHANGES,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    UpdateNotificationChoicesRequestGroups object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UpdateNotificationChoicesRequestGroupsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'ELIGIBILITY':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.ELIGIBILITY = valueDes;
          break;
        case r'BLOOD_REQUESTS':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.BLOOD_REQUESTS = valueDes;
          break;
        case r'DRIVE_ANNOUNCEMENTS':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.DRIVE_ANNOUNCEMENTS = valueDes;
          break;
        case r'DRIVE_CHANGES':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.DRIVE_CHANGES = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  UpdateNotificationChoicesRequestGroups deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UpdateNotificationChoicesRequestGroupsBuilder();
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


