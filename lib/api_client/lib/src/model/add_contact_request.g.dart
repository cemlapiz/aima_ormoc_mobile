// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_contact_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AddContactRequest extends AddContactRequest {
  @override
  final String code;

  factory _$AddContactRequest([
    void Function(AddContactRequestBuilder)? updates,
  ]) => (AddContactRequestBuilder()..update(updates))._build();

  _$AddContactRequest._({required this.code}) : super._();
  @override
  AddContactRequest rebuild(void Function(AddContactRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AddContactRequestBuilder toBuilder() =>
      AddContactRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AddContactRequest && code == other.code;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'AddContactRequest',
    )..add('code', code)).toString();
  }
}

class AddContactRequestBuilder
    implements Builder<AddContactRequest, AddContactRequestBuilder> {
  _$AddContactRequest? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  AddContactRequestBuilder() {
    AddContactRequest._defaults(this);
  }

  AddContactRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AddContactRequest other) {
    _$v = other as _$AddContactRequest;
  }

  @override
  void update(void Function(AddContactRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AddContactRequest build() => _build();

  _$AddContactRequest _build() {
    final _$result =
        _$v ??
        _$AddContactRequest._(
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'AddContactRequest',
            'code',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
