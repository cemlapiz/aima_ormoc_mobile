// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'terms_row_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TermsRowResource extends TermsRowResource {
  @override
  final bool header;
  @override
  final BuiltList<TermsCellResource> cells;

  factory _$TermsRowResource([
    void Function(TermsRowResourceBuilder)? updates,
  ]) => (TermsRowResourceBuilder()..update(updates))._build();

  _$TermsRowResource._({required this.header, required this.cells}) : super._();
  @override
  TermsRowResource rebuild(void Function(TermsRowResourceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TermsRowResourceBuilder toBuilder() =>
      TermsRowResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TermsRowResource &&
        header == other.header &&
        cells == other.cells;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, header.hashCode);
    _$hash = $jc(_$hash, cells.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TermsRowResource')
          ..add('header', header)
          ..add('cells', cells))
        .toString();
  }
}

class TermsRowResourceBuilder
    implements Builder<TermsRowResource, TermsRowResourceBuilder> {
  _$TermsRowResource? _$v;

  bool? _header;
  bool? get header => _$this._header;
  set header(bool? header) => _$this._header = header;

  ListBuilder<TermsCellResource>? _cells;
  ListBuilder<TermsCellResource> get cells =>
      _$this._cells ??= ListBuilder<TermsCellResource>();
  set cells(ListBuilder<TermsCellResource>? cells) => _$this._cells = cells;

  TermsRowResourceBuilder() {
    TermsRowResource._defaults(this);
  }

  TermsRowResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _header = $v.header;
      _cells = $v.cells.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TermsRowResource other) {
    _$v = other as _$TermsRowResource;
  }

  @override
  void update(void Function(TermsRowResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TermsRowResource build() => _build();

  _$TermsRowResource _build() {
    _$TermsRowResource _$result;
    try {
      _$result =
          _$v ??
          _$TermsRowResource._(
            header: BuiltValueNullFieldError.checkNotNull(
              header,
              r'TermsRowResource',
              'header',
            ),
            cells: cells.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'cells';
        cells.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'TermsRowResource',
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
