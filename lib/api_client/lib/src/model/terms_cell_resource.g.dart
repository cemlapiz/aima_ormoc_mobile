// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'terms_cell_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TermsCellResource extends TermsCellResource {
  @override
  final BuiltList<TermsSpanResource> spans;

  factory _$TermsCellResource([
    void Function(TermsCellResourceBuilder)? updates,
  ]) => (TermsCellResourceBuilder()..update(updates))._build();

  _$TermsCellResource._({required this.spans}) : super._();
  @override
  TermsCellResource rebuild(void Function(TermsCellResourceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TermsCellResourceBuilder toBuilder() =>
      TermsCellResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TermsCellResource && spans == other.spans;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, spans.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'TermsCellResource',
    )..add('spans', spans)).toString();
  }
}

class TermsCellResourceBuilder
    implements Builder<TermsCellResource, TermsCellResourceBuilder> {
  _$TermsCellResource? _$v;

  ListBuilder<TermsSpanResource>? _spans;
  ListBuilder<TermsSpanResource> get spans =>
      _$this._spans ??= ListBuilder<TermsSpanResource>();
  set spans(ListBuilder<TermsSpanResource>? spans) => _$this._spans = spans;

  TermsCellResourceBuilder() {
    TermsCellResource._defaults(this);
  }

  TermsCellResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _spans = $v.spans.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TermsCellResource other) {
    _$v = other as _$TermsCellResource;
  }

  @override
  void update(void Function(TermsCellResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TermsCellResource build() => _build();

  _$TermsCellResource _build() {
    _$TermsCellResource _$result;
    try {
      _$result = _$v ?? _$TermsCellResource._(spans: spans.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'spans';
        spans.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'TermsCellResource',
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
