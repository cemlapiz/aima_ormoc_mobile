// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_choices_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$NotificationChoicesResource extends NotificationChoicesResource {
  @override
  final BuiltList<NotificationChoicesResourceGroupsInner> groups;
  @override
  final String? breakUntil;

  factory _$NotificationChoicesResource([
    void Function(NotificationChoicesResourceBuilder)? updates,
  ]) => (NotificationChoicesResourceBuilder()..update(updates))._build();

  _$NotificationChoicesResource._({required this.groups, this.breakUntil})
    : super._();
  @override
  NotificationChoicesResource rebuild(
    void Function(NotificationChoicesResourceBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  NotificationChoicesResourceBuilder toBuilder() =>
      NotificationChoicesResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is NotificationChoicesResource &&
        groups == other.groups &&
        breakUntil == other.breakUntil;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, groups.hashCode);
    _$hash = $jc(_$hash, breakUntil.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'NotificationChoicesResource')
          ..add('groups', groups)
          ..add('breakUntil', breakUntil))
        .toString();
  }
}

class NotificationChoicesResourceBuilder
    implements
        Builder<
          NotificationChoicesResource,
          NotificationChoicesResourceBuilder
        > {
  _$NotificationChoicesResource? _$v;

  ListBuilder<NotificationChoicesResourceGroupsInner>? _groups;
  ListBuilder<NotificationChoicesResourceGroupsInner> get groups =>
      _$this._groups ??= ListBuilder<NotificationChoicesResourceGroupsInner>();
  set groups(ListBuilder<NotificationChoicesResourceGroupsInner>? groups) =>
      _$this._groups = groups;

  String? _breakUntil;
  String? get breakUntil => _$this._breakUntil;
  set breakUntil(String? breakUntil) => _$this._breakUntil = breakUntil;

  NotificationChoicesResourceBuilder() {
    NotificationChoicesResource._defaults(this);
  }

  NotificationChoicesResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _groups = $v.groups.toBuilder();
      _breakUntil = $v.breakUntil;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(NotificationChoicesResource other) {
    _$v = other as _$NotificationChoicesResource;
  }

  @override
  void update(void Function(NotificationChoicesResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  NotificationChoicesResource build() => _build();

  _$NotificationChoicesResource _build() {
    _$NotificationChoicesResource _$result;
    try {
      _$result =
          _$v ??
          _$NotificationChoicesResource._(
            groups: groups.build(),
            breakUntil: breakUntil,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'groups';
        groups.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'NotificationChoicesResource',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
