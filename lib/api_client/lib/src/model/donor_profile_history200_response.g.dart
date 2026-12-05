// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donor_profile_history200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DonorProfileHistory200Response extends DonorProfileHistory200Response {
  @override
  final BuiltList<DonationVisitResource> data;
  @override
  final DonorProfileHistory200ResponseLinks links;
  @override
  final DonorProfileHistory200ResponseMeta meta;

  factory _$DonorProfileHistory200Response([
    void Function(DonorProfileHistory200ResponseBuilder)? updates,
  ]) => (DonorProfileHistory200ResponseBuilder()..update(updates))._build();

  _$DonorProfileHistory200Response._({
    required this.data,
    required this.links,
    required this.meta,
  }) : super._();
  @override
  DonorProfileHistory200Response rebuild(
    void Function(DonorProfileHistory200ResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  DonorProfileHistory200ResponseBuilder toBuilder() =>
      DonorProfileHistory200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DonorProfileHistory200Response &&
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
    return (newBuiltValueToStringHelper(r'DonorProfileHistory200Response')
          ..add('data', data)
          ..add('links', links)
          ..add('meta', meta))
        .toString();
  }
}

class DonorProfileHistory200ResponseBuilder
    implements
        Builder<
          DonorProfileHistory200Response,
          DonorProfileHistory200ResponseBuilder
        > {
  _$DonorProfileHistory200Response? _$v;

  ListBuilder<DonationVisitResource>? _data;
  ListBuilder<DonationVisitResource> get data =>
      _$this._data ??= ListBuilder<DonationVisitResource>();
  set data(ListBuilder<DonationVisitResource>? data) => _$this._data = data;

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

  DonorProfileHistory200ResponseBuilder() {
    DonorProfileHistory200Response._defaults(this);
  }

  DonorProfileHistory200ResponseBuilder get _$this {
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
  void replace(DonorProfileHistory200Response other) {
    _$v = other as _$DonorProfileHistory200Response;
  }

  @override
  void update(void Function(DonorProfileHistory200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DonorProfileHistory200Response build() => _build();

  _$DonorProfileHistory200Response _build() {
    _$DonorProfileHistory200Response _$result;
    try {
      _$result =
          _$v ??
          _$DonorProfileHistory200Response._(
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
          r'DonorProfileHistory200Response',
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
