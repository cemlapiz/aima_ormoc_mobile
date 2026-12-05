//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'donor_eligibility_resource_suggestions.g.dart';

/// The \"You can help\" callout: matching requests and upcoming drives. Null unless the donor is eligible with no visit underway and there is something to offer.
///
/// Properties:
/// * [title] 
/// * [requests] 
/// * [drives] 
/// * [message] 
@BuiltValue()
abstract class DonorEligibilityResourceSuggestions implements Built<DonorEligibilityResourceSuggestions, DonorEligibilityResourceSuggestionsBuilder> {
  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'requests')
  int get requests;

  @BuiltValueField(wireName: r'drives')
  int get drives;

  @BuiltValueField(wireName: r'message')
  String get message;

  DonorEligibilityResourceSuggestions._();

  factory DonorEligibilityResourceSuggestions([void updates(DonorEligibilityResourceSuggestionsBuilder b)]) = _$DonorEligibilityResourceSuggestions;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DonorEligibilityResourceSuggestionsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DonorEligibilityResourceSuggestions> get serializer => _$DonorEligibilityResourceSuggestionsSerializer();
}

class _$DonorEligibilityResourceSuggestionsSerializer implements PrimitiveSerializer<DonorEligibilityResourceSuggestions> {
  @override
  final Iterable<Type> types = const [DonorEligibilityResourceSuggestions, _$DonorEligibilityResourceSuggestions];

  @override
  final String wireName = r'DonorEligibilityResourceSuggestions';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DonorEligibilityResourceSuggestions object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'requests';
    yield serializers.serialize(
      object.requests,
      specifiedType: const FullType(int),
    );
    yield r'drives';
    yield serializers.serialize(
      object.drives,
      specifiedType: const FullType(int),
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
    DonorEligibilityResourceSuggestions object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required DonorEligibilityResourceSuggestionsBuilder result,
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
        case r'requests':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.requests = valueDes;
          break;
        case r'drives':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.drives = valueDes;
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
  DonorEligibilityResourceSuggestions deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DonorEligibilityResourceSuggestionsBuilder();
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


