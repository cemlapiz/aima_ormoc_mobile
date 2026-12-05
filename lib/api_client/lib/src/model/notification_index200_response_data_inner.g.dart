// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_index200_response_data_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const NotificationIndex200ResponseDataInnerCategoryEnum
_$notificationIndex200ResponseDataInnerCategoryEnum_security =
    const NotificationIndex200ResponseDataInnerCategoryEnum._('security');
const NotificationIndex200ResponseDataInnerCategoryEnum
_$notificationIndex200ResponseDataInnerCategoryEnum_drive =
    const NotificationIndex200ResponseDataInnerCategoryEnum._('drive');
const NotificationIndex200ResponseDataInnerCategoryEnum
_$notificationIndex200ResponseDataInnerCategoryEnum_eligibility =
    const NotificationIndex200ResponseDataInnerCategoryEnum._('eligibility');
const NotificationIndex200ResponseDataInnerCategoryEnum
_$notificationIndex200ResponseDataInnerCategoryEnum_match =
    const NotificationIndex200ResponseDataInnerCategoryEnum._('match');

NotificationIndex200ResponseDataInnerCategoryEnum
_$notificationIndex200ResponseDataInnerCategoryEnumValueOf(String name) {
  switch (name) {
    case 'security':
      return _$notificationIndex200ResponseDataInnerCategoryEnum_security;
    case 'drive':
      return _$notificationIndex200ResponseDataInnerCategoryEnum_drive;
    case 'eligibility':
      return _$notificationIndex200ResponseDataInnerCategoryEnum_eligibility;
    case 'match':
      return _$notificationIndex200ResponseDataInnerCategoryEnum_match;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<NotificationIndex200ResponseDataInnerCategoryEnum>
_$notificationIndex200ResponseDataInnerCategoryEnumValues =
    BuiltSet<NotificationIndex200ResponseDataInnerCategoryEnum>(
      const <NotificationIndex200ResponseDataInnerCategoryEnum>[
        _$notificationIndex200ResponseDataInnerCategoryEnum_security,
        _$notificationIndex200ResponseDataInnerCategoryEnum_drive,
        _$notificationIndex200ResponseDataInnerCategoryEnum_eligibility,
        _$notificationIndex200ResponseDataInnerCategoryEnum_match,
      ],
    );

Serializer<NotificationIndex200ResponseDataInnerCategoryEnum>
_$notificationIndex200ResponseDataInnerCategoryEnumSerializer =
    _$NotificationIndex200ResponseDataInnerCategoryEnumSerializer();

class _$NotificationIndex200ResponseDataInnerCategoryEnumSerializer
    implements
        PrimitiveSerializer<NotificationIndex200ResponseDataInnerCategoryEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'security': 'security',
    'drive': 'drive',
    'eligibility': 'eligibility',
    'match': 'match',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'security': 'security',
    'drive': 'drive',
    'eligibility': 'eligibility',
    'match': 'match',
  };

  @override
  final Iterable<Type> types = const <Type>[
    NotificationIndex200ResponseDataInnerCategoryEnum,
  ];
  @override
  final String wireName = 'NotificationIndex200ResponseDataInnerCategoryEnum';

  @override
  Object serialize(
    Serializers serializers,
    NotificationIndex200ResponseDataInnerCategoryEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  NotificationIndex200ResponseDataInnerCategoryEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => NotificationIndex200ResponseDataInnerCategoryEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$NotificationIndex200ResponseDataInner
    extends NotificationIndex200ResponseDataInner {
  @override
  final String id;
  @override
  final String title;
  @override
  final String body;
  @override
  final NotificationIndex200ResponseDataInnerCategoryEnum category;
  @override
  final bool isRead;
  @override
  final String? targetReference;
  @override
  final String createdAt;

  factory _$NotificationIndex200ResponseDataInner([
    void Function(NotificationIndex200ResponseDataInnerBuilder)? updates,
  ]) => (NotificationIndex200ResponseDataInnerBuilder()..update(updates))
      ._build();

  _$NotificationIndex200ResponseDataInner._({
    required this.id,
    required this.title,
    required this.body,
    required this.category,
    required this.isRead,
    this.targetReference,
    required this.createdAt,
  }) : super._();
  @override
  NotificationIndex200ResponseDataInner rebuild(
    void Function(NotificationIndex200ResponseDataInnerBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  NotificationIndex200ResponseDataInnerBuilder toBuilder() =>
      NotificationIndex200ResponseDataInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is NotificationIndex200ResponseDataInner &&
        id == other.id &&
        title == other.title &&
        body == other.body &&
        category == other.category &&
        isRead == other.isRead &&
        targetReference == other.targetReference &&
        createdAt == other.createdAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, body.hashCode);
    _$hash = $jc(_$hash, category.hashCode);
    _$hash = $jc(_$hash, isRead.hashCode);
    _$hash = $jc(_$hash, targetReference.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'NotificationIndex200ResponseDataInner',
          )
          ..add('id', id)
          ..add('title', title)
          ..add('body', body)
          ..add('category', category)
          ..add('isRead', isRead)
          ..add('targetReference', targetReference)
          ..add('createdAt', createdAt))
        .toString();
  }
}

class NotificationIndex200ResponseDataInnerBuilder
    implements
        Builder<
          NotificationIndex200ResponseDataInner,
          NotificationIndex200ResponseDataInnerBuilder
        > {
  _$NotificationIndex200ResponseDataInner? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _body;
  String? get body => _$this._body;
  set body(String? body) => _$this._body = body;

  NotificationIndex200ResponseDataInnerCategoryEnum? _category;
  NotificationIndex200ResponseDataInnerCategoryEnum? get category =>
      _$this._category;
  set category(NotificationIndex200ResponseDataInnerCategoryEnum? category) =>
      _$this._category = category;

  bool? _isRead;
  bool? get isRead => _$this._isRead;
  set isRead(bool? isRead) => _$this._isRead = isRead;

  String? _targetReference;
  String? get targetReference => _$this._targetReference;
  set targetReference(String? targetReference) =>
      _$this._targetReference = targetReference;

  String? _createdAt;
  String? get createdAt => _$this._createdAt;
  set createdAt(String? createdAt) => _$this._createdAt = createdAt;

  NotificationIndex200ResponseDataInnerBuilder() {
    NotificationIndex200ResponseDataInner._defaults(this);
  }

  NotificationIndex200ResponseDataInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _title = $v.title;
      _body = $v.body;
      _category = $v.category;
      _isRead = $v.isRead;
      _targetReference = $v.targetReference;
      _createdAt = $v.createdAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(NotificationIndex200ResponseDataInner other) {
    _$v = other as _$NotificationIndex200ResponseDataInner;
  }

  @override
  void update(
    void Function(NotificationIndex200ResponseDataInnerBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  NotificationIndex200ResponseDataInner build() => _build();

  _$NotificationIndex200ResponseDataInner _build() {
    final _$result =
        _$v ??
        _$NotificationIndex200ResponseDataInner._(
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'NotificationIndex200ResponseDataInner',
            'id',
          ),
          title: BuiltValueNullFieldError.checkNotNull(
            title,
            r'NotificationIndex200ResponseDataInner',
            'title',
          ),
          body: BuiltValueNullFieldError.checkNotNull(
            body,
            r'NotificationIndex200ResponseDataInner',
            'body',
          ),
          category: BuiltValueNullFieldError.checkNotNull(
            category,
            r'NotificationIndex200ResponseDataInner',
            'category',
          ),
          isRead: BuiltValueNullFieldError.checkNotNull(
            isRead,
            r'NotificationIndex200ResponseDataInner',
            'isRead',
          ),
          targetReference: targetReference,
          createdAt: BuiltValueNullFieldError.checkNotNull(
            createdAt,
            r'NotificationIndex200ResponseDataInner',
            'createdAt',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
