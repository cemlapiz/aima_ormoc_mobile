// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_notification_choices_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UpdateNotificationChoicesRequest
    extends UpdateNotificationChoicesRequest {
  @override
  final UpdateNotificationChoicesRequestGroups groups;

  factory _$UpdateNotificationChoicesRequest([
    void Function(UpdateNotificationChoicesRequestBuilder)? updates,
  ]) => (UpdateNotificationChoicesRequestBuilder()..update(updates))._build();

  _$UpdateNotificationChoicesRequest._({required this.groups}) : super._();
  @override
  UpdateNotificationChoicesRequest rebuild(
    void Function(UpdateNotificationChoicesRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  UpdateNotificationChoicesRequestBuilder toBuilder() =>
      UpdateNotificationChoicesRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UpdateNotificationChoicesRequest && groups == other.groups;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, groups.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'UpdateNotificationChoicesRequest',
    )..add('groups', groups)).toString();
  }
}

class UpdateNotificationChoicesRequestBuilder
    implements
        Builder<
          UpdateNotificationChoicesRequest,
          UpdateNotificationChoicesRequestBuilder
        > {
  _$UpdateNotificationChoicesRequest? _$v;

  UpdateNotificationChoicesRequestGroupsBuilder? _groups;
  UpdateNotificationChoicesRequestGroupsBuilder get groups =>
      _$this._groups ??= UpdateNotificationChoicesRequestGroupsBuilder();
  set groups(UpdateNotificationChoicesRequestGroupsBuilder? groups) =>
      _$this._groups = groups;

  UpdateNotificationChoicesRequestBuilder() {
    UpdateNotificationChoicesRequest._defaults(this);
  }

  UpdateNotificationChoicesRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _groups = $v.groups.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UpdateNotificationChoicesRequest other) {
    _$v = other as _$UpdateNotificationChoicesRequest;
  }

  @override
  void update(void Function(UpdateNotificationChoicesRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UpdateNotificationChoicesRequest build() => _build();

  _$UpdateNotificationChoicesRequest _build() {
    _$UpdateNotificationChoicesRequest _$result;
    try {
      _$result =
          _$v ?? _$UpdateNotificationChoicesRequest._(groups: groups.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'groups';
        groups.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'UpdateNotificationChoicesRequest',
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
