// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donor_eligibility_resource_suggestions.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DonorEligibilityResourceSuggestions
    extends DonorEligibilityResourceSuggestions {
  @override
  final String title;
  @override
  final int requests;
  @override
  final int drives;
  @override
  final String message;

  factory _$DonorEligibilityResourceSuggestions([
    void Function(DonorEligibilityResourceSuggestionsBuilder)? updates,
  ]) =>
      (DonorEligibilityResourceSuggestionsBuilder()..update(updates))._build();

  _$DonorEligibilityResourceSuggestions._({
    required this.title,
    required this.requests,
    required this.drives,
    required this.message,
  }) : super._();
  @override
  DonorEligibilityResourceSuggestions rebuild(
    void Function(DonorEligibilityResourceSuggestionsBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  DonorEligibilityResourceSuggestionsBuilder toBuilder() =>
      DonorEligibilityResourceSuggestionsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DonorEligibilityResourceSuggestions &&
        title == other.title &&
        requests == other.requests &&
        drives == other.drives &&
        message == other.message;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, requests.hashCode);
    _$hash = $jc(_$hash, drives.hashCode);
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DonorEligibilityResourceSuggestions')
          ..add('title', title)
          ..add('requests', requests)
          ..add('drives', drives)
          ..add('message', message))
        .toString();
  }
}

class DonorEligibilityResourceSuggestionsBuilder
    implements
        Builder<
          DonorEligibilityResourceSuggestions,
          DonorEligibilityResourceSuggestionsBuilder
        > {
  _$DonorEligibilityResourceSuggestions? _$v;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  int? _requests;
  int? get requests => _$this._requests;
  set requests(int? requests) => _$this._requests = requests;

  int? _drives;
  int? get drives => _$this._drives;
  set drives(int? drives) => _$this._drives = drives;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  DonorEligibilityResourceSuggestionsBuilder() {
    DonorEligibilityResourceSuggestions._defaults(this);
  }

  DonorEligibilityResourceSuggestionsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _title = $v.title;
      _requests = $v.requests;
      _drives = $v.drives;
      _message = $v.message;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DonorEligibilityResourceSuggestions other) {
    _$v = other as _$DonorEligibilityResourceSuggestions;
  }

  @override
  void update(
    void Function(DonorEligibilityResourceSuggestionsBuilder)? updates,
  ) {
    if (updates != null) updates(this);
  }

  @override
  DonorEligibilityResourceSuggestions build() => _build();

  _$DonorEligibilityResourceSuggestions _build() {
    final _$result =
        _$v ??
        _$DonorEligibilityResourceSuggestions._(
          title: BuiltValueNullFieldError.checkNotNull(
            title,
            r'DonorEligibilityResourceSuggestions',
            'title',
          ),
          requests: BuiltValueNullFieldError.checkNotNull(
            requests,
            r'DonorEligibilityResourceSuggestions',
            'requests',
          ),
          drives: BuiltValueNullFieldError.checkNotNull(
            drives,
            r'DonorEligibilityResourceSuggestions',
            'drives',
          ),
          message: BuiltValueNullFieldError.checkNotNull(
            message,
            r'DonorEligibilityResourceSuggestions',
            'message',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
