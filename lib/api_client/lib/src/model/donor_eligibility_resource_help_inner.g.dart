// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donor_eligibility_resource_help_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DonorEligibilityResourceHelpInner
    extends DonorEligibilityResourceHelpInner {
  @override
  final String title;
  @override
  final String text;

  factory _$DonorEligibilityResourceHelpInner([
    void Function(DonorEligibilityResourceHelpInnerBuilder)? updates,
  ]) => (DonorEligibilityResourceHelpInnerBuilder()..update(updates))._build();

  _$DonorEligibilityResourceHelpInner._({
    required this.title,
    required this.text,
  }) : super._();
  @override
  DonorEligibilityResourceHelpInner rebuild(
    void Function(DonorEligibilityResourceHelpInnerBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  DonorEligibilityResourceHelpInnerBuilder toBuilder() =>
      DonorEligibilityResourceHelpInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DonorEligibilityResourceHelpInner &&
        title == other.title &&
        text == other.text;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, text.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DonorEligibilityResourceHelpInner')
          ..add('title', title)
          ..add('text', text))
        .toString();
  }
}

class DonorEligibilityResourceHelpInnerBuilder
    implements
        Builder<
          DonorEligibilityResourceHelpInner,
          DonorEligibilityResourceHelpInnerBuilder
        > {
  _$DonorEligibilityResourceHelpInner? _$v;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _text;
  String? get text => _$this._text;
  set text(String? text) => _$this._text = text;

  DonorEligibilityResourceHelpInnerBuilder() {
    DonorEligibilityResourceHelpInner._defaults(this);
  }

  DonorEligibilityResourceHelpInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _title = $v.title;
      _text = $v.text;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DonorEligibilityResourceHelpInner other) {
    _$v = other as _$DonorEligibilityResourceHelpInner;
  }

  @override
  void update(
    void Function(DonorEligibilityResourceHelpInnerBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  DonorEligibilityResourceHelpInner build() => _build();

  _$DonorEligibilityResourceHelpInner _build() {
    final _$result =
        _$v ??
        _$DonorEligibilityResourceHelpInner._(
          title: BuiltValueNullFieldError.checkNotNull(
            title,
            r'DonorEligibilityResourceHelpInner',
            'title',
          ),
          text: BuiltValueNullFieldError.checkNotNull(
            text,
            r'DonorEligibilityResourceHelpInner',
            'text',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
