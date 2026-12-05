// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_notification_choices_request_groups.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UpdateNotificationChoicesRequestGroups
    extends UpdateNotificationChoicesRequestGroups {
  @override
  final bool ELIGIBILITY;
  @override
  final bool BLOOD_REQUESTS;
  @override
  final bool DRIVE_ANNOUNCEMENTS;
  @override
  final bool DRIVE_CHANGES;

  factory _$UpdateNotificationChoicesRequestGroups([
    void Function(UpdateNotificationChoicesRequestGroupsBuilder)? updates,
  ]) => (UpdateNotificationChoicesRequestGroupsBuilder()..update(updates))
      ._build();

  _$UpdateNotificationChoicesRequestGroups._({
    required this.ELIGIBILITY,
    required this.BLOOD_REQUESTS,
    required this.DRIVE_ANNOUNCEMENTS,
    required this.DRIVE_CHANGES,
  }) : super._();
  @override
  UpdateNotificationChoicesRequestGroups rebuild(
    void Function(UpdateNotificationChoicesRequestGroupsBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  UpdateNotificationChoicesRequestGroupsBuilder toBuilder() =>
      UpdateNotificationChoicesRequestGroupsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UpdateNotificationChoicesRequestGroups &&
        ELIGIBILITY == other.ELIGIBILITY &&
        BLOOD_REQUESTS == other.BLOOD_REQUESTS &&
        DRIVE_ANNOUNCEMENTS == other.DRIVE_ANNOUNCEMENTS &&
        DRIVE_CHANGES == other.DRIVE_CHANGES;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, ELIGIBILITY.hashCode);
    _$hash = $jc(_$hash, BLOOD_REQUESTS.hashCode);
    _$hash = $jc(_$hash, DRIVE_ANNOUNCEMENTS.hashCode);
    _$hash = $jc(_$hash, DRIVE_CHANGES.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'UpdateNotificationChoicesRequestGroups',
          )
          ..add('ELIGIBILITY', ELIGIBILITY)
          ..add('BLOOD_REQUESTS', BLOOD_REQUESTS)
          ..add('DRIVE_ANNOUNCEMENTS', DRIVE_ANNOUNCEMENTS)
          ..add('DRIVE_CHANGES', DRIVE_CHANGES))
        .toString();
  }
}

class UpdateNotificationChoicesRequestGroupsBuilder
    implements
        Builder<
          UpdateNotificationChoicesRequestGroups,
          UpdateNotificationChoicesRequestGroupsBuilder
        > {
  _$UpdateNotificationChoicesRequestGroups? _$v;

  bool? _ELIGIBILITY;
  bool? get ELIGIBILITY => _$this._ELIGIBILITY;
  set ELIGIBILITY(bool? ELIGIBILITY) => _$this._ELIGIBILITY = ELIGIBILITY;

  bool? _BLOOD_REQUESTS;
  bool? get BLOOD_REQUESTS => _$this._BLOOD_REQUESTS;
  set BLOOD_REQUESTS(bool? BLOOD_REQUESTS) =>
      _$this._BLOOD_REQUESTS = BLOOD_REQUESTS;

  bool? _DRIVE_ANNOUNCEMENTS;
  bool? get DRIVE_ANNOUNCEMENTS => _$this._DRIVE_ANNOUNCEMENTS;
  set DRIVE_ANNOUNCEMENTS(bool? DRIVE_ANNOUNCEMENTS) =>
      _$this._DRIVE_ANNOUNCEMENTS = DRIVE_ANNOUNCEMENTS;

  bool? _DRIVE_CHANGES;
  bool? get DRIVE_CHANGES => _$this._DRIVE_CHANGES;
  set DRIVE_CHANGES(bool? DRIVE_CHANGES) =>
      _$this._DRIVE_CHANGES = DRIVE_CHANGES;

  UpdateNotificationChoicesRequestGroupsBuilder() {
    UpdateNotificationChoicesRequestGroups._defaults(this);
  }

  UpdateNotificationChoicesRequestGroupsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _ELIGIBILITY = $v.ELIGIBILITY;
      _BLOOD_REQUESTS = $v.BLOOD_REQUESTS;
      _DRIVE_ANNOUNCEMENTS = $v.DRIVE_ANNOUNCEMENTS;
      _DRIVE_CHANGES = $v.DRIVE_CHANGES;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UpdateNotificationChoicesRequestGroups other) {
    _$v = other as _$UpdateNotificationChoicesRequestGroups;
  }

  @override
  void update(
    void Function(UpdateNotificationChoicesRequestGroupsBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  UpdateNotificationChoicesRequestGroups build() => _build();

  _$UpdateNotificationChoicesRequestGroups _build() {
    final _$result =
        _$v ??
        _$UpdateNotificationChoicesRequestGroups._(
          ELIGIBILITY: BuiltValueNullFieldError.checkNotNull(
            ELIGIBILITY,
            r'UpdateNotificationChoicesRequestGroups',
            'ELIGIBILITY',
          ),
          BLOOD_REQUESTS: BuiltValueNullFieldError.checkNotNull(
            BLOOD_REQUESTS,
            r'UpdateNotificationChoicesRequestGroups',
            'BLOOD_REQUESTS',
          ),
          DRIVE_ANNOUNCEMENTS: BuiltValueNullFieldError.checkNotNull(
            DRIVE_ANNOUNCEMENTS,
            r'UpdateNotificationChoicesRequestGroups',
            'DRIVE_ANNOUNCEMENTS',
          ),
          DRIVE_CHANGES: BuiltValueNullFieldError.checkNotNull(
            DRIVE_CHANGES,
            r'UpdateNotificationChoicesRequestGroups',
            'DRIVE_CHANGES',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
