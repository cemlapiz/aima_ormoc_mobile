//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'donor_eligibility_resource_visit.g.dart';

/// The visit-underway callout the Eligibility page shows; null when there is none.
///
/// Properties:
/// * [title] 
/// * [siteName] 
/// * [message] 
@BuiltValue()
abstract class DonorEligibilityResourceVisit implements Built<DonorEligibilityResourceVisit, DonorEligibilityResourceVisitBuilder> {
  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'site_name')
  String get siteName;

  @BuiltValueField(wireName: r'message')
  String get message;

  DonorEligibilityResourceVisit._();

  factory DonorEligibilityResourceVisit([void updates(DonorEligibilityResourceVisitBuilder b)]) = _$DonorEligibilityResourceVisit;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DonorEligibilityResourceVisitBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DonorEligibilityResourceVisit> get serializer => _$DonorEligibilityResourceVisitSerializer();
}

class _$DonorEligibilityResourceVisitSerializer implements PrimitiveSerializer<DonorEligibilityResourceVisit> {
  @override
  final Iterable<Type> types = const [DonorEligibilityResourceVisit, _$DonorEligibilityResourceVisit];

  @override
  final String wireName = r'DonorEligibilityResourceVisit';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DonorEligibilityResourceVisit object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'site_name';
    yield serializers.serialize(
      object.siteName,
      specifiedType: const FullType(String),
    );
    yield r'message';
    yield serializers.serialize(
      object.message,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DonorEligibilityResourceVisit object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DonorEligibilityResourceVisitBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'site_name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.siteName = valueDes;
          break;
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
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
  DonorEligibilityResourceVisit deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DonorEligibilityResourceVisitBuilder();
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


