// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donor_request_index200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DonorRequestIndex200Response extends DonorRequestIndex200Response {
  @override
  final BuiltList<DonorRequestSummaryResource> data;
  @override
  final DonorProfileHistory200ResponseLinks links;
  @override
  final DonorProfileHistory200ResponseMeta meta;

  factory _$DonorRequestIndex200Response([
    void Function(DonorRequestIndex200ResponseBuilder)? updates,
  ]) => (DonorRequestIndex200ResponseBuilder()..update(updates))._build();

  _$DonorRequestIndex200Response._({
    required this.data,
    required this.links,
    required this.meta,
  }) : super._();
  @override
  DonorRequestIndex200Response rebuild(
    void Function(DonorRequestIndex200ResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  DonorRequestIndex200ResponseBuilder toBuilder() =>
      DonorRequestIndex200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DonorRequestIndex200Response &&
        data == other.data &&
        links == other.links &&
        meta == other.meta;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jc(_$hash, links.hashCode);
    _$hash = $jc(_$hash, meta.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DonorRequestIndex200Response')
          ..add('data', data)
          ..add('links', links)
          ..add('meta', meta))
        .toString();
  }
}

class DonorRequestIndex200ResponseBuilder
    implements
        Builder<
          DonorRequestIndex200Response,
          DonorRequestIndex200ResponseBuilder
        > {
  _$DonorRequestIndex200Response? _$v;

  ListBuilder<DonorRequestSummaryResource>? _data;
  ListBuilder<DonorRequestSummaryResource> get data =>
      _$this._data ??= ListBuilder<DonorRequestSummaryResource>();
  set data(ListBuilder<DonorRequestSummaryResource>? data) =>
      _$this._data = data;

  DonorProfileHistory200ResponseLinksBuilder? _links;
  DonorProfileHistory200ResponseLinksBuilder get links =>
      _$this._links ??= DonorProfileHistory200ResponseLinksBuilder();
  set links(DonorProfileHistory200ResponseLinksBuilder? links) =>
      _$this._links = links;

  DonorProfileHistory200ResponseMetaBuilder? _meta;
  DonorProfileHistory200ResponseMetaBuilder get meta =>
      _$this._meta ??= DonorProfileHistory200ResponseMetaBuilder();
  set meta(DonorProfileHistory200ResponseMetaBuilder? meta) =>
      _$this._meta = meta;

  DonorRequestIndex200ResponseBuilder() {
    DonorRequestIndex200Response._defaults(this);
  }

  DonorRequestIndex200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data.toBuilder();
      _links = $v.links.toBuilder();
      _meta = $v.meta.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DonorRequestIndex200Response other) {
    _$v = other as _$DonorRequestIndex200Response;
  }

  @override
  void update(void Function(DonorRequestIndex200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DonorRequestIndex200Response build() => _build();

  _$DonorRequestIndex200Response _build() {
    _$DonorRequestIndex200Response _$result;
    try {
      _$result =
          _$v ??
          _$DonorRequestIndex200Response._(
            data: data.build(),
            links: links.build(),
            meta: meta.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        data.build();
        _$failedField = 'links';
        links.build();
        _$failedField = 'meta';
        meta.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'DonorRequestIndex200Response',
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
