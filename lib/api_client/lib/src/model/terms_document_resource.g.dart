// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'terms_document_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TermsDocumentResource extends TermsDocumentResource {
  @override
  final String version;
  @override
  final BuiltList<TermsBlockResource> blocks;

  factory _$TermsDocumentResource([
    void Function(TermsDocumentResourceBuilder)? updates,
  ]) => (TermsDocumentResourceBuilder()..update(updates))._build();

  _$TermsDocumentResource._({required this.version, required this.blocks})
    : super._();
  @override
  TermsDocumentResource rebuild(
    void Function(TermsDocumentResourceBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  TermsDocumentResourceBuilder toBuilder() =>
      TermsDocumentResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TermsDocumentResource &&
        version == other.version &&
        blocks == other.blocks;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jc(_$hash, blocks.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TermsDocumentResource')
          ..add('version', version)
          ..add('blocks', blocks))
        .toString();
  }
}

class TermsDocumentResourceBuilder
    implements Builder<TermsDocumentResource, TermsDocumentResourceBuilder> {
  _$TermsDocumentResource? _$v;

  String? _version;
  String? get version => _$this._version;
  set version(String? version) => _$this._version = version;

  ListBuilder<TermsBlockResource>? _blocks;
  ListBuilder<TermsBlockResource> get blocks =>
      _$this._blocks ??= ListBuilder<TermsBlockResource>();
  set blocks(ListBuilder<TermsBlockResource>? blocks) =>
      _$this._blocks = blocks;

  TermsDocumentResourceBuilder() {
    TermsDocumentResource._defaults(this);
  }

  TermsDocumentResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _version = $v.version;
      _blocks = $v.blocks.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TermsDocumentResource other) {
    _$v = other as _$TermsDocumentResource;
  }

  @override
  void update(void Function(TermsDocumentResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TermsDocumentResource build() => _build();

  _$TermsDocumentResource _build() {
    _$TermsDocumentResource _$result;
    try {
      _$result =
          _$v ??
          _$TermsDocumentResource._(
            version: BuiltValueNullFieldError.checkNotNull(
              version,
              r'TermsDocumentResource',
              'version',
            ),
            blocks: blocks.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'blocks';
        blocks.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'TermsDocumentResource',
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
