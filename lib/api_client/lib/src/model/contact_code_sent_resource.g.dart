// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_code_sent_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ContactCodeSentResource extends ContactCodeSentResource {
  @override
  final String contact;
  @override
  final String expiresAt;

  factory _$ContactCodeSentResource([
    void Function(ContactCodeSentResourceBuilder)? updates,
  ]) => (ContactCodeSentResourceBuilder()..update(updates))._build();

  _$ContactCodeSentResource._({required this.contact, required this.expiresAt})
    : super._();
  @override
  ContactCodeSentResource rebuild(
    void Function(ContactCodeSentResourceBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ContactCodeSentResourceBuilder toBuilder() =>
      ContactCodeSentResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ContactCodeSentResource &&
        contact == other.contact &&
        expiresAt == other.expiresAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, contact.hashCode);
    _$hash = $jc(_$hash, expiresAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ContactCodeSentResource')
          ..add('contact', contact)
          ..add('expiresAt', expiresAt))
        .toString();
  }
}

class ContactCodeSentResourceBuilder
    implements
        Builder<ContactCodeSentResource, ContactCodeSentResourceBuilder> {
  _$ContactCodeSentResource? _$v;

  String? _contact;
  String? get contact => _$this._contact;
  set contact(String? contact) => _$this._contact = contact;

  String? _expiresAt;
  String? get expiresAt => _$this._expiresAt;
  set expiresAt(String? expiresAt) => _$this._expiresAt = expiresAt;

  ContactCodeSentResourceBuilder() {
    ContactCodeSentResource._defaults(this);
  }

  ContactCodeSentResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _contact = $v.contact;
      _expiresAt = $v.expiresAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ContactCodeSentResource other) {
    _$v = other as _$ContactCodeSentResource;
  }

  @override
  void update(void Function(ContactCodeSentResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ContactCodeSentResource build() => _build();

  _$ContactCodeSentResource _build() {
    final _$result =
        _$v ??
        _$ContactCodeSentResource._(
          contact: BuiltValueNullFieldError.checkNotNull(
            contact,
            r'ContactCodeSentResource',
            'contact',
          ),
          expiresAt: BuiltValueNullFieldError.checkNotNull(
            expiresAt,
            r'ContactCodeSentResource',
            'expiresAt',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
