// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_choices_resource_groups_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$NotificationChoicesResourceGroupsInner
    extends NotificationChoicesResourceGroupsInner {
  @override
  final String key;
  @override
  final String label;
  @override
  final String description;
  @override
  final bool enabled;

  factory _$NotificationChoicesResourceGroupsInner([
    void Function(NotificationChoicesResourceGroupsInnerBuilder)? updates,
  ]) => (NotificationChoicesResourceGroupsInnerBuilder()..update(updates))
      ._build();

  _$NotificationChoicesResourceGroupsInner._({
    required this.key,
    required this.label,
    required this.description,
    required this.enabled,
  }) : super._();
  @override
  NotificationChoicesResourceGroupsInner rebuild(
    void Function(NotificationChoicesResourceGroupsInnerBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  NotificationChoicesResourceGroupsInnerBuilder toBuilder() =>
      NotificationChoicesResourceGroupsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is NotificationChoicesResourceGroupsInner &&
        key == other.key &&
        label == other.label &&
        description == other.description &&
        enabled == other.enabled;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, key.hashCode);
    _$hash = $jc(_$hash, label.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, enabled.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'NotificationChoicesResourceGroupsInner',
          )
          ..add('key', key)
          ..add('label', label)
          ..add('description', description)
          ..add('enabled', enabled))
        .toString();
  }
}

class NotificationChoicesResourceGroupsInnerBuilder
    implements
        Builder<
          NotificationChoicesResourceGroupsInner,
          NotificationChoicesResourceGroupsInnerBuilder
        > {
  _$NotificationChoicesResourceGroupsInner? _$v;

  String? _key;
  String? get key => _$this._key;
  set key(String? key) => _$this._key = key;

  String? _label;
  String? get label => _$this._label;
  set label(String? label) => _$this._label = label;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  bool? _enabled;
  bool? get enabled => _$this._enabled;
  set enabled(bool? enabled) => _$this._enabled = enabled;

  NotificationChoicesResourceGroupsInnerBuilder() {
    NotificationChoicesResourceGroupsInner._defaults(this);
  }

  NotificationChoicesResourceGroupsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _key = $v.key;
      _label = $v.label;
      _description = $v.description;
      _enabled = $v.enabled;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(NotificationChoicesResourceGroupsInner other) {
    _$v = other as _$NotificationChoicesResourceGroupsInner;
  }

  @override
  void update(
    void Function(NotificationChoicesResourceGroupsInnerBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  NotificationChoicesResourceGroupsInner build() => _build();

  _$NotificationChoicesResourceGroupsInner _build() {
    final _$result =
        _$v ??
        _$NotificationChoicesResourceGroupsInner._(
          key: BuiltValueNullFieldError.checkNotNull(
            key,
            r'NotificationChoicesResourceGroupsInner',
            'key',
          ),
          label: BuiltValueNullFieldError.checkNotNull(
            label,
            r'NotificationChoicesResourceGroupsInner',
            'label',
          ),
          description: BuiltValueNullFieldError.checkNotNull(
            description,
            r'NotificationChoicesResourceGroupsInner',
            'description',
          ),
          enabled: BuiltValueNullFieldError.checkNotNull(
            enabled,
            r'NotificationChoicesResourceGroupsInner',
            'enabled',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
