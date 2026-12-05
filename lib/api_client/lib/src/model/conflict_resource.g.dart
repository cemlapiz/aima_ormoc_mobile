// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conflict_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ConflictResource extends ConflictResource {
  @override
  final String message;

  factory _$ConflictResource([
    void Function(ConflictResourceBuilder)? updates,
  ]) => (ConflictResourceBuilder()..update(updates))._build();

  _$ConflictResource._({required this.message}) : super._();
  @override
  ConflictResource rebuild(void Function(ConflictResourceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ConflictResourceBuilder toBuilder() =>
      ConflictResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ConflictResource && message == other.message;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'ConflictResource',
    )..add('message', message)).toString();
  }
}

class ConflictResourceBuilder
    implements Builder<ConflictResource, ConflictResourceBuilder> {
  _$ConflictResource? _$v;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  ConflictResourceBuilder() {
    ConflictResource._defaults(this);
  }

  ConflictResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _message = $v.message;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ConflictResource other) {
    _$v = other as _$ConflictResource;
  }

  @override
  void update(void Function(ConflictResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ConflictResource build() => _build();

  _$ConflictResource _build() {
    final _$result =
        _$v ??
        _$ConflictResource._(
          message: BuiltValueNullFieldError.checkNotNull(
            message,
            r'ConflictResource',
            'message',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
