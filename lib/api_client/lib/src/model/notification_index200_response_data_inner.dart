//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'notification_index200_response_data_inner.g.dart';

/// NotificationIndex200ResponseDataInner
///
/// Properties:
/// * [id] 
/// * [title] 
/// * [body] 
/// * [category] 
/// * [isRead] 
/// * [targetReference] 
/// * [createdAt] 
@BuiltValue()
abstract class NotificationIndex200ResponseDataInner implements Built<NotificationIndex200ResponseDataInner, NotificationIndex200ResponseDataInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'body')
  String get body;

  @BuiltValueField(wireName: r'category')
  NotificationIndex200ResponseDataInnerCategoryEnum get category;
  // enum categoryEnum {  security,  drive,  eligibility,  match,  };

  @BuiltValueField(wireName: r'is_read')
  bool get isRead;

  @BuiltValueField(wireName: r'target_reference')
  String? get targetReference;

  @BuiltValueField(wireName: r'created_at')
  String get createdAt;

  NotificationIndex200ResponseDataInner._();

  factory NotificationIndex200ResponseDataInner([void updates(NotificationIndex200ResponseDataInnerBuilder b)]) = _$NotificationIndex200ResponseDataInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(NotificationIndex200ResponseDataInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<NotificationIndex200ResponseDataInner> get serializer => _$NotificationIndex200ResponseDataInnerSerializer();
}

class _$NotificationIndex200ResponseDataInnerSerializer implements PrimitiveSerializer<NotificationIndex200ResponseDataInner> {
  @override
  final Iterable<Type> types = const [NotificationIndex200ResponseDataInner, _$NotificationIndex200ResponseDataInner];

  @override
  final String wireName = r'NotificationIndex200ResponseDataInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    NotificationIndex200ResponseDataInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'body';
    yield serializers.serialize(
      object.body,
      specifiedType: const FullType(String),
    );
    yield r'category';
    yield serializers.serialize(
      object.category,
      specifiedType: const FullType(NotificationIndex200ResponseDataInnerCategoryEnum),
    );
    yield r'is_read';
    yield serializers.serialize(
      object.isRead,
      specifiedType: const FullType(bool),
    );
    yield r'target_reference';
    yield object.targetReference == null ? null : serializers.serialize(
      object.targetReference,
      specifiedType: const FullType.nullable(String),
    );
    yield r'created_at';
    yield serializers.serialize(
      object.createdAt,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    NotificationIndex200ResponseDataInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required NotificationIndex200ResponseDataInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'body':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.body = valueDes;
          break;
        case r'category':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(NotificationIndex200ResponseDataInnerCategoryEnum),
          ) as NotificationIndex200ResponseDataInnerCategoryEnum;
          result.category = valueDes;
          break;
        case r'is_read':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.isRead = valueDes;
          break;
        case r'target_reference':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.targetReference = valueDes;
          break;
        case r'created_at':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.createdAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  NotificationIndex200ResponseDataInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = NotificationIndex200ResponseDataInnerBuilder();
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


class NotificationIndex200ResponseDataInnerCategoryEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'security')
  static const NotificationIndex200ResponseDataInnerCategoryEnum security = _$notificationIndex200ResponseDataInnerCategoryEnum_security;
  @BuiltValueEnumConst(wireName: r'drive')
  static const NotificationIndex200ResponseDataInnerCategoryEnum drive = _$notificationIndex200ResponseDataInnerCategoryEnum_drive;
  @BuiltValueEnumConst(wireName: r'eligibility')
  static const NotificationIndex200ResponseDataInnerCategoryEnum eligibility = _$notificationIndex200ResponseDataInnerCategoryEnum_eligibility;
  @BuiltValueEnumConst(wireName: r'match')
  static const NotificationIndex200ResponseDataInnerCategoryEnum match = _$notificationIndex200ResponseDataInnerCategoryEnum_match;

  static Serializer<NotificationIndex200ResponseDataInnerCategoryEnum> get serializer => _$notificationIndex200ResponseDataInnerCategoryEnumSerializer;

  const NotificationIndex200ResponseDataInnerCategoryEnum._(String name): super(name);

  static BuiltSet<NotificationIndex200ResponseDataInnerCategoryEnum> get values => _$notificationIndex200ResponseDataInnerCategoryEnumValues;
  static NotificationIndex200ResponseDataInnerCategoryEnum valueOf(String name) => _$notificationIndex200ResponseDataInnerCategoryEnumValueOf(name);
}

