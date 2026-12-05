// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'password_reset_code_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PasswordResetCodeRequest extends PasswordResetCodeRequest {
  @override
  final String contact;
  @override
  final String code;

  factory _$PasswordResetCodeRequest([
    void Function(PasswordResetCodeRequestBuilder)? updates,
  ]) => (PasswordResetCodeRequestBuilder()..update(updates))._build();

  _$PasswordResetCodeRequest._({required this.contact, required this.code})
    : super._();
  @override
  PasswordResetCodeRequest rebuild(
    void Function(PasswordResetCodeRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PasswordResetCodeRequestBuilder toBuilder() =>
      PasswordResetCodeRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PasswordResetCodeRequest &&
        contact == other.contact &&
        code == other.code;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, contact.hashCode);
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PasswordResetCodeRequest')
          ..add('contact', contact)
          ..add('code', code))
        .toString();
  }
}

class PasswordResetCodeRequestBuilder
    implements
        Builder<PasswordResetCodeRequest, PasswordResetCodeRequestBuilder> {
  _$PasswordResetCodeRequest? _$v;

  String? _contact;
  String? get contact => _$this._contact;
  set contact(String? contact) => _$this._contact = contact;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  PasswordResetCodeRequestBuilder() {
    PasswordResetCodeRequest._defaults(this);
  }

  PasswordResetCodeRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _contact = $v.contact;
      _code = $v.code;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PasswordResetCodeRequest other) {
    _$v = other as _$PasswordResetCodeRequest;
  }

  @override
  void update(void Function(PasswordResetCodeRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PasswordResetCodeRequest build() => _build();

  _$PasswordResetCodeRequest _build() {
    final _$result =
        _$v ??
        _$PasswordResetCodeRequest._(
          contact: BuiltValueNullFieldError.checkNotNull(
            contact,
            r'PasswordResetCodeRequest',
            'contact',
          ),
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'PasswordResetCodeRequest',
            'code',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
