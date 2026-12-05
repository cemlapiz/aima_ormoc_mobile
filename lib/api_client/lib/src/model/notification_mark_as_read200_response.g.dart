// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_mark_as_read200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$NotificationMarkAsRead200Response
    extends NotificationMarkAsRead200Response {
  @override
  final String id;
  @override
  final bool isRead;

  factory _$NotificationMarkAsRead200Response([
    void Function(NotificationMarkAsRead200ResponseBuilder)? updates,
  ]) => (NotificationMarkAsRead200ResponseBuilder()..update(updates))._build();

  _$NotificationMarkAsRead200Response._({
    required this.id,
    required this.isRead,
  }) : super._();
  @override
  NotificationMarkAsRead200Response rebuild(
    void Function(NotificationMarkAsRead200ResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  NotificationMarkAsRead200ResponseBuilder toBuilder() =>
      NotificationMarkAsRead200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is NotificationMarkAsRead200Response &&
        id == other.id &&
        isRead == other.isRead;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, isRead.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'NotificationMarkAsRead200Response')
          ..add('id', id)
          ..add('isRead', isRead))
        .toString();
  }
}

class NotificationMarkAsRead200ResponseBuilder
    implements
        Builder<
          NotificationMarkAsRead200Response,
          NotificationMarkAsRead200ResponseBuilder
        > {
  _$NotificationMarkAsRead200Response? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  bool? _isRead;
  bool? get isRead => _$this._isRead;
  set isRead(bool? isRead) => _$this._isRead = isRead;

  NotificationMarkAsRead200ResponseBuilder() {
    NotificationMarkAsRead200Response._defaults(this);
  }

  NotificationMarkAsRead200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _isRead = $v.isRead;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(NotificationMarkAsRead200Response other) {
    _$v = other as _$NotificationMarkAsRead200Response;
  }

  @override
  void update(
    void Function(NotificationMarkAsRead200ResponseBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  NotificationMarkAsRead200Response build() => _build();

  _$NotificationMarkAsRead200Response _build() {
    final _$result =
        _$v ??
        _$NotificationMarkAsRead200Response._(
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'NotificationMarkAsRead200Response',
            'id',
          ),
          isRead: BuiltValueNullFieldError.checkNotNull(
            isRead,
            r'NotificationMarkAsRead200Response',
            'isRead',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
