// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MessageResource extends MessageResource {
  @override
  final String message;

  factory _$MessageResource([void Function(MessageResourceBuilder)? updates]) =>
      (MessageResourceBuilder()..update(updates))._build();

  _$MessageResource._({required this.message}) : super._();
  @override
  MessageResource rebuild(void Function(MessageResourceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MessageResourceBuilder toBuilder() => MessageResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MessageResource && message == other.message;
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
      r'MessageResource',
    )..add('message', message)).toString();
  }
}

class MessageResourceBuilder
    implements Builder<MessageResource, MessageResourceBuilder> {
  _$MessageResource? _$v;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  MessageResourceBuilder() {
    MessageResource._defaults(this);
  }

  MessageResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _message = $v.message;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MessageResource other) {
    _$v = other as _$MessageResource;
  }

  @override
  void update(void Function(MessageResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MessageResource build() => _build();

  _$MessageResource _build() {
    final _$result =
        _$v ??
        _$MessageResource._(
          message: BuiltValueNullFieldError.checkNotNull(
            message,
            r'MessageResource',
            'message',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
