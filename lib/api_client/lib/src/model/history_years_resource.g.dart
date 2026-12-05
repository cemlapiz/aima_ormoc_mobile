// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'history_years_resource.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$HistoryYearsResource extends HistoryYearsResource {
  @override
  final BuiltList<int> years;

  factory _$HistoryYearsResource([
    void Function(HistoryYearsResourceBuilder)? updates,
  ]) => (HistoryYearsResourceBuilder()..update(updates))._build();

  _$HistoryYearsResource._({required this.years}) : super._();
  @override
  HistoryYearsResource rebuild(
    void Function(HistoryYearsResourceBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  HistoryYearsResourceBuilder toBuilder() =>
      HistoryYearsResourceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is HistoryYearsResource && years == other.years;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, years.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'HistoryYearsResource',
    )..add('years', years)).toString();
  }
}

class HistoryYearsResourceBuilder
    implements Builder<HistoryYearsResource, HistoryYearsResourceBuilder> {
  _$HistoryYearsResource? _$v;

  ListBuilder<int>? _years;
  ListBuilder<int> get years => _$this._years ??= ListBuilder<int>();
  set years(ListBuilder<int>? years) => _$this._years = years;

  HistoryYearsResourceBuilder() {
    HistoryYearsResource._defaults(this);
  }

  HistoryYearsResourceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _years = $v.years.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(HistoryYearsResource other) {
    _$v = other as _$HistoryYearsResource;
  }

  @override
  void update(void Function(HistoryYearsResourceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  HistoryYearsResource build() => _build();

  _$HistoryYearsResource _build() {
    _$HistoryYearsResource _$result;
    try {
      _$result = _$v ?? _$HistoryYearsResource._(years: years.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'years';
        years.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'HistoryYearsResource',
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
