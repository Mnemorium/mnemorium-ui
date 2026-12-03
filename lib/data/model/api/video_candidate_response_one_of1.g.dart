// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_candidate_response_one_of1.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$VideoCandidateResponseOneOf1CWProxy {
  VideoCandidateResponseOneOf1 kind(VideoCandidateResponseOneOf1KindEnum kind);

  VideoCandidateResponseOneOf1 reference(VideoReferenceResponse reference);

  VideoCandidateResponseOneOf1 title(String title);

  VideoCandidateResponseOneOf1 year(int? year);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `VideoCandidateResponseOneOf1(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VideoCandidateResponseOneOf1(...).copyWith(id: 12, name: "My name")
  /// ```
  VideoCandidateResponseOneOf1 call({
    VideoCandidateResponseOneOf1KindEnum kind,
    VideoReferenceResponse reference,
    String title,
    int? year,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfVideoCandidateResponseOneOf1.copyWith(...)` or call `instanceOfVideoCandidateResponseOneOf1.copyWith.fieldName(value)` for a single field.
class _$VideoCandidateResponseOneOf1CWProxyImpl
    implements _$VideoCandidateResponseOneOf1CWProxy {
  const _$VideoCandidateResponseOneOf1CWProxyImpl(this._value);

  final VideoCandidateResponseOneOf1 _value;

  @override
  VideoCandidateResponseOneOf1 kind(
    VideoCandidateResponseOneOf1KindEnum kind,
  ) => call(kind: kind);

  @override
  VideoCandidateResponseOneOf1 reference(VideoReferenceResponse reference) =>
      call(reference: reference);

  @override
  VideoCandidateResponseOneOf1 title(String title) => call(title: title);

  @override
  VideoCandidateResponseOneOf1 year(int? year) => call(year: year);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `VideoCandidateResponseOneOf1(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VideoCandidateResponseOneOf1(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  VideoCandidateResponseOneOf1 call({
    Object? kind = const $CopyWithPlaceholder(),
    Object? reference = const $CopyWithPlaceholder(),
    Object? title = const $CopyWithPlaceholder(),
    Object? year = const $CopyWithPlaceholder(),
  }) {
    return VideoCandidateResponseOneOf1(
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as VideoCandidateResponseOneOf1KindEnum,
      reference: reference == const $CopyWithPlaceholder() || reference == null
          ? _value.reference
          // ignore: cast_nullable_to_non_nullable
          : reference as VideoReferenceResponse,
      title: title == const $CopyWithPlaceholder() || title == null
          ? _value.title
          // ignore: cast_nullable_to_non_nullable
          : title as String,
      year: year == const $CopyWithPlaceholder()
          ? _value.year
          // ignore: cast_nullable_to_non_nullable
          : year as int?,
    );
  }
}

extension $VideoCandidateResponseOneOf1CopyWith
    on VideoCandidateResponseOneOf1 {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfVideoCandidateResponseOneOf1.copyWith(...)` or `instanceOfVideoCandidateResponseOneOf1.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$VideoCandidateResponseOneOf1CWProxy get copyWith =>
      _$VideoCandidateResponseOneOf1CWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VideoCandidateResponseOneOf1 _$VideoCandidateResponseOneOf1FromJson(
  Map<String, dynamic> json,
) => $checkedCreate('VideoCandidateResponseOneOf1', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['kind', 'reference', 'title']);
  final val = VideoCandidateResponseOneOf1(
    kind: $checkedConvert(
      'kind',
      (v) => $enumDecode(
        _$VideoCandidateResponseOneOf1KindEnumEnumMap,
        v,
        unknownValue:
            VideoCandidateResponseOneOf1KindEnum.unknownDefaultOpenApi,
      ),
    ),
    reference: $checkedConvert(
      'reference',
      (v) => VideoReferenceResponse.fromJson(v as Map<String, dynamic>),
    ),
    title: $checkedConvert('title', (v) => v as String),
    year: $checkedConvert('year', (v) => (v as num?)?.toInt()),
  );
  return val;
});

Map<String, dynamic> _$VideoCandidateResponseOneOf1ToJson(
  VideoCandidateResponseOneOf1 instance,
) => <String, dynamic>{
  'kind': _$VideoCandidateResponseOneOf1KindEnumEnumMap[instance.kind]!,
  'reference': instance.reference.toJson(),
  'title': instance.title,
  'year': ?instance.year,
};

const _$VideoCandidateResponseOneOf1KindEnumEnumMap = {
  VideoCandidateResponseOneOf1KindEnum.series: 'series',
  VideoCandidateResponseOneOf1KindEnum.unknownDefaultOpenApi:
      'unknown_default_open_api',
};
