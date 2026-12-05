//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'personal_information_resource.g.dart';

/// PersonalInformationResource
///
/// Properties:
/// * [fullName] 
/// * [birthdate] - Date of birth, `YYYY-MM-DD`.
/// * [sex] - As recorded, for example `MALE` or `FEMALE`.
/// * [address] - Barangay, city and province.
@BuiltValue()
abstract class PersonalInformationResource implements Built<PersonalInformationResource, PersonalInformationResourceBuilder> {
  @BuiltValueField(wireName: r'full_name')
  String get fullName;

  /// Date of birth, `YYYY-MM-DD`.
  @BuiltValueField(wireName: r'birthdate')
  String? get birthdate;

  /// As recorded, for example `MALE` or `FEMALE`.
  @BuiltValueField(wireName: r'sex')
  String? get sex;

  /// Barangay, city and province.
  @BuiltValueField(wireName: r'address')
  String? get address;

  PersonalInformationResource._();

  factory PersonalInformationResource([void updates(PersonalInformationResourceBuilder b)]) = _$PersonalInformationResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PersonalInformationResourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PersonalInformationResource> get serializer => _$PersonalInformationResourceSerializer();
}

class _$PersonalInformationResourceSerializer implements PrimitiveSerializer<PersonalInformationResource> {
  @override
  final Iterable<Type> types = const [PersonalInformationResource, _$PersonalInformationResource];

  @override
  final String wireName = r'PersonalInformationResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PersonalInformationResource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'full_name';
    yield serializers.serialize(
      object.fullName,
      specifiedType: const FullType(String),
    );
    yield r'birthdate';
    yield object.birthdate == null ? null : serializers.serialize(
      object.birthdate,
      specifiedType: const FullType.nullable(String),
    );
    yield r'sex';
    yield object.sex == null ? null : serializers.serialize(
      object.sex,
      specifiedType: const FullType.nullable(String),
    );
    yield r'address';
    yield object.address == null ? null : serializers.serialize(
      object.address,
      specifiedType: const FullType.nullable(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PersonalInformationResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PersonalInformationResourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'full_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.fullName = valueDes;
          break;
        case r'birthdate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.birthdate = valueDes;
          break;
        case r'sex':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.sex = valueDes;
          break;
        case r'address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.address = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PersonalInformationResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PersonalInformationResourceBuilder();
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


