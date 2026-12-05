// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'password_reset_requested_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PasswordResetRequestedResource extends PasswordResetRequestedResource {
  @override
  final String message;
  @override
  final String method;

  factory _$PasswordResetRequestedResource([
    void Function(PasswordResetRequestedResourceBuilder)? updates,
  ]) => (PasswordResetRequestedResourceBuilder()..update(updates))._build();

  _$PasswordResetRequestedResource._({
    required this.message,
    required this.method,
  }) : super._();
  @override
  PasswordResetRequestedResource rebuild(
    void Function(PasswordResetRequestedResourceBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PasswordResetRequestedResourceBuilder toBuilder() =>
      PasswordResetRequestedResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PasswordResetRequestedResource &&
        message == other.message &&
        method == other.method;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jc(_$hash, method.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PasswordResetRequestedResource')
          ..add('message', message)
          ..add('method', method))
        .toString();
  }
}

class PasswordResetRequestedResourceBuilder
    implements
        Builder<
          PasswordResetRequestedResource,
          PasswordResetRequestedResourceBuilder
        > {
  _$PasswordResetRequestedResource? _$v;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  String? _method;
  String? get method => _$this._method;
  set method(String? method) => _$this._method = method;

  PasswordResetRequestedResourceBuilder() {
    PasswordResetRequestedResource._defaults(this);
  }

  PasswordResetRequestedResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _message = $v.message;
      _method = $v.method;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PasswordResetRequestedResource other) {
    _$v = other as _$PasswordResetRequestedResource;
  }

  @override
  void update(void Function(PasswordResetRequestedResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PasswordResetRequestedResource build() => _build();

  _$PasswordResetRequestedResource _build() {
    final _$result =
        _$v ??
        _$PasswordResetRequestedResource._(
          message: BuiltValueNullFieldError.checkNotNull(
            message,
            r'PasswordResetRequestedResource',
            'message',
          ),
          method: BuiltValueNullFieldError.checkNotNull(
            method,
            r'PasswordResetRequestedResource',
            'method',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
