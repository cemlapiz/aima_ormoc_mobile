// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'terms_block_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TermsBlockResource extends TermsBlockResource {
  @override
  final String type;
  @override
  final int level;
  @override
  final bool ordered;
  @override
  final int? number;
  @override
  final String? anchor;
  @override
  final BuiltList<TermsSpanResource> spans;
  @override
  final BuiltList<TermsRowResource> rows;

  factory _$TermsBlockResource([
    void Function(TermsBlockResourceBuilder)? updates,
  ]) => (TermsBlockResourceBuilder()..update(updates))._build();

  _$TermsBlockResource._({
    required this.type,
    required this.level,
    required this.ordered,
    this.number,
    this.anchor,
    required this.spans,
    required this.rows,
  }) : super._();
  @override
  TermsBlockResource rebuild(
    void Function(TermsBlockResourceBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  TermsBlockResourceBuilder toBuilder() =>
      TermsBlockResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TermsBlockResource &&
        type == other.type &&
        level == other.level &&
        ordered == other.ordered &&
        number == other.number &&
        anchor == other.anchor &&
        spans == other.spans &&
        rows == other.rows;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, level.hashCode);
    _$hash = $jc(_$hash, ordered.hashCode);
    _$hash = $jc(_$hash, number.hashCode);
    _$hash = $jc(_$hash, anchor.hashCode);
    _$hash = $jc(_$hash, spans.hashCode);
    _$hash = $jc(_$hash, rows.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TermsBlockResource')
          ..add('type', type)
          ..add('level', level)
          ..add('ordered', ordered)
          ..add('number', number)
          ..add('anchor', anchor)
          ..add('spans', spans)
          ..add('rows', rows))
        .toString();
  }
}

class TermsBlockResourceBuilder
    implements Builder<TermsBlockResource, TermsBlockResourceBuilder> {
  _$TermsBlockResource? _$v;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  int? _level;
  int? get level => _$this._level;
  set level(int? level) => _$this._level = level;

  bool? _ordered;
  bool? get ordered => _$this._ordered;
  set ordered(bool? ordered) => _$this._ordered = ordered;

  int? _number;
  int? get number => _$this._number;
  set number(int? number) => _$this._number = number;

  String? _anchor;
  String? get anchor => _$this._anchor;
  set anchor(String? anchor) => _$this._anchor = anchor;

  ListBuilder<TermsSpanResource>? _spans;
  ListBuilder<TermsSpanResource> get spans =>
      _$this._spans ??= ListBuilder<TermsSpanResource>();
  set spans(ListBuilder<TermsSpanResource>? spans) => _$this._spans = spans;

  ListBuilder<TermsRowResource>? _rows;
  ListBuilder<TermsRowResource> get rows =>
      _$this._rows ??= ListBuilder<TermsRowResource>();
  set rows(ListBuilder<TermsRowResource>? rows) => _$this._rows = rows;

  TermsBlockResourceBuilder() {
    TermsBlockResource._defaults(this);
  }

  TermsBlockResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _type = $v.type;
      _level = $v.level;
      _ordered = $v.ordered;
      _number = $v.number;
      _anchor = $v.anchor;
      _spans = $v.spans.toBuilder();
      _rows = $v.rows.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TermsBlockResource other) {
    _$v = other as _$TermsBlockResource;
  }

  @override
  void update(void Function(TermsBlockResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TermsBlockResource build() => _build();

  _$TermsBlockResource _build() {
    _$TermsBlockResource _$result;
    try {
      _$result =
          _$v ??
          _$TermsBlockResource._(
            type: BuiltValueNullFieldError.checkNotNull(
              type,
              r'TermsBlockResource',
              'type',
            ),
            level: BuiltValueNullFieldError.checkNotNull(
              level,
              r'TermsBlockResource',
              'level',
            ),
            ordered: BuiltValueNullFieldError.checkNotNull(
              ordered,
              r'TermsBlockResource',
              'ordered',
            ),
            number: number,
            anchor: anchor,
            spans: spans.build(),
            rows: rows.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'spans';
        spans.build();
        _$failedField = 'rows';
        rows.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'TermsBlockResource',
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
