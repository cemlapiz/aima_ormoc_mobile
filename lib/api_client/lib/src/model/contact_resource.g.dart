// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ContactResource extends ContactResource {
  @override
  final int id;
  @override
  final String contact;
  @override
  final String kind;
  @override
  final bool verified;
  @override
  final bool notify;
  @override
  final bool canRemove;

  factory _$ContactResource([void Function(ContactResourceBuilder)? updates]) =>
      (ContactResourceBuilder()..update(updates))._build();

  _$ContactResource._({
    required this.id,
    required this.contact,
    required this.kind,
    required this.verified,
    required this.notify,
    required this.canRemove,
  }) : super._();
  @override
  ContactResource rebuild(void Function(ContactResourceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ContactResourceBuilder toBuilder() => ContactResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ContactResource &&
        id == other.id &&
        contact == other.contact &&
        kind == other.kind &&
        verified == other.verified &&
        notify == other.notify &&
        canRemove == other.canRemove;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, contact.hashCode);
    _$hash = $jc(_$hash, kind.hashCode);
    _$hash = $jc(_$hash, verified.hashCode);
    _$hash = $jc(_$hash, notify.hashCode);
    _$hash = $jc(_$hash, canRemove.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ContactResource')
          ..add('id', id)
          ..add('contact', contact)
          ..add('kind', kind)
          ..add('verified', verified)
          ..add('notify', notify)
          ..add('canRemove', canRemove))
        .toString();
  }
}

class ContactResourceBuilder
    implements Builder<ContactResource, ContactResourceBuilder> {
  _$ContactResource? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _contact;
  String? get contact => _$this._contact;
  set contact(String? contact) => _$this._contact = contact;

  String? _kind;
  String? get kind => _$this._kind;
  set kind(String? kind) => _$this._kind = kind;

  bool? _verified;
  bool? get verified => _$this._verified;
  set verified(bool? verified) => _$this._verified = verified;

  bool? _notify;
  bool? get notify => _$this._notify;
  set notify(bool? notify) => _$this._notify = notify;

  bool? _canRemove;
  bool? get canRemove => _$this._canRemove;
  set canRemove(bool? canRemove) => _$this._canRemove = canRemove;

  ContactResourceBuilder() {
    ContactResource._defaults(this);
  }

  ContactResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _contact = $v.contact;
      _kind = $v.kind;
      _verified = $v.verified;
      _notify = $v.notify;
      _canRemove = $v.canRemove;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ContactResource other) {
    _$v = other as _$ContactResource;
  }

  @override
  void update(void Function(ContactResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ContactResource build() => _build();

  _$ContactResource _build() {
    final _$result =
        _$v ??
        _$ContactResource._(
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'ContactResource',
            'id',
          ),
          contact: BuiltValueNullFieldError.checkNotNull(
            contact,
            r'ContactResource',
            'contact',
          ),
          kind: BuiltValueNullFieldError.checkNotNull(
            kind,
            r'ContactResource',
            'kind',
          ),
          verified: BuiltValueNullFieldError.checkNotNull(
            verified,
            r'ContactResource',
            'verified',
          ),
          notify: BuiltValueNullFieldError.checkNotNull(
            notify,
            r'ContactResource',
            'notify',
          ),
          canRemove: BuiltValueNullFieldError.checkNotNull(
            canRemove,
            r'ContactResource',
            'canRemove',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
