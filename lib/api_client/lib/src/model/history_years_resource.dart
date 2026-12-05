//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'history_years_resource.g.dart';

/// HistoryYearsResource
///
/// Properties:
/// * [years] - Newest first.
@BuiltValue()
abstract class HistoryYearsResource implements Built<HistoryYearsResource, HistoryYearsResourceBuilder> {
  /// Newest first.
  @BuiltValueField(wireName: r'years')
  BuiltList<int> get years;

  HistoryYearsResource._();

  factory HistoryYearsResource([void updates(HistoryYearsResourceBuilder b)]) = _$HistoryYearsResource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(HistoryYearsResourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<HistoryYearsResource> get serializer => _$HistoryYearsResourceSerializer();
}

class _$HistoryYearsResourceSerializer implements PrimitiveSerializer<HistoryYearsResource> {
  @override
  final Iterable<Type> types = const [HistoryYearsResource, _$HistoryYearsResource];

  @override
  final String wireName = r'HistoryYearsResource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    HistoryYearsResource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'years';
    yield serializers.serialize(
      object.years,
      specifiedType: const FullType(BuiltList, [FullType(int)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    HistoryYearsResource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required HistoryYearsResourceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'years':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(int)]),
          ) as BuiltList<int>;
          result.years.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  HistoryYearsResource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = HistoryYearsResourceBuilder();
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


