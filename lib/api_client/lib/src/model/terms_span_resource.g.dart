// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'terms_span_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TermsSpanResource extends TermsSpanResource {
  @override
  final String text;
  @override
  final bool bold;
  @override
  final bool italic;
  @override
  final String? href;

  factory _$TermsSpanResource([
    void Function(TermsSpanResourceBuilder)? updates,
  ]) => (TermsSpanResourceBuilder()..update(updates))._build();

  _$TermsSpanResource._({
    required this.text,
    required this.bold,
    required this.italic,
    this.href,
  }) : super._();
  @override
  TermsSpanResource rebuild(void Function(TermsSpanResourceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TermsSpanResourceBuilder toBuilder() =>
      TermsSpanResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TermsSpanResource &&
        text == other.text &&
        bold == other.bold &&
        italic == other.italic &&
        href == other.href;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, text.hashCode);
    _$hash = $jc(_$hash, bold.hashCode);
    _$hash = $jc(_$hash, italic.hashCode);
    _$hash = $jc(_$hash, href.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TermsSpanResource')
          ..add('text', text)
          ..add('bold', bold)
          ..add('italic', italic)
          ..add('href', href))
        .toString();
  }
}

class TermsSpanResourceBuilder
    implements Builder<TermsSpanResource, TermsSpanResourceBuilder> {
  _$TermsSpanResource? _$v;

  String? _text;
  String? get text => _$this._text;
  set text(String? text) => _$this._text = text;

  bool? _bold;
  bool? get bold => _$this._bold;
  set bold(bool? bold) => _$this._bold = bold;

  bool? _italic;
  bool? get italic => _$this._italic;
  set italic(bool? italic) => _$this._italic = italic;

  String? _href;
  String? get href => _$this._href;
  set href(String? href) => _$this._href = href;

  TermsSpanResourceBuilder() {
    TermsSpanResource._defaults(this);
  }

  TermsSpanResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _text = $v.text;
      _bold = $v.bold;
      _italic = $v.italic;
      _href = $v.href;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TermsSpanResource other) {
    _$v = other as _$TermsSpanResource;
  }

  @override
  void update(void Function(TermsSpanResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TermsSpanResource build() => _build();

  _$TermsSpanResource _build() {
    final _$result =
        _$v ??
        _$TermsSpanResource._(
          text: BuiltValueNullFieldError.checkNotNull(
            text,
            r'TermsSpanResource',
            'text',
          ),
          bold: BuiltValueNullFieldError.checkNotNull(
            bold,
            r'TermsSpanResource',
            'bold',
          ),
          italic: BuiltValueNullFieldError.checkNotNull(
            italic,
            r'TermsSpanResource',
            'italic',
          ),
          href: href,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
