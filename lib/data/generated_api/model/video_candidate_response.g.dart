// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_candidate_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$VideoCandidateResponseCWProxy {
  VideoCandidateResponse kind(VideoCandidateResponseKindEnum kind);

  VideoCandidateResponse reference(VideoReferenceResponse reference);

  VideoCandidateResponse title(String title);

  VideoCandidateResponse year(int? year);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `VideoCandidateResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VideoCandidateResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  VideoCandidateResponse call({
    VideoCandidateResponseKindEnum kind,
    VideoReferenceResponse reference,
    String title,
    int? year,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfVideoCandidateResponse.copyWith(...)` or call `instanceOfVideoCandidateResponse.copyWith.fieldName(value)` for a single field.
class _$VideoCandidateResponseCWProxyImpl
    implements _$VideoCandidateResponseCWProxy {
  const _$VideoCandidateResponseCWProxyImpl(this._value);

  final VideoCandidateResponse _value;

  @override
  VideoCandidateResponse kind(VideoCandidateResponseKindEnum kind) =>
      call(kind: kind);

  @override
  VideoCandidateResponse reference(VideoReferenceResponse reference) =>
      call(reference: reference);

  @override
  VideoCandidateResponse title(String title) => call(title: title);

  @override
  VideoCandidateResponse year(int? year) => call(year: year);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `VideoCandidateResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VideoCandidateResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  VideoCandidateResponse call({
    Object? kind = const $CopyWithPlaceholder(),
    Object? reference = const $CopyWithPlaceholder(),
    Object? title = const $CopyWithPlaceholder(),
    Object? year = const $CopyWithPlaceholder(),
  }) {
    return VideoCandidateResponse(
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as VideoCandidateResponseKindEnum,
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

extension $VideoCandidateResponseCopyWith on VideoCandidateResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfVideoCandidateResponse.copyWith(...)` or `instanceOfVideoCandidateResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$VideoCandidateResponseCWProxy get copyWith =>
      _$VideoCandidateResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VideoCandidateResponse _$VideoCandidateResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('VideoCandidateResponse', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['kind', 'reference', 'title']);
  final val = VideoCandidateResponse(
    kind: $checkedConvert(
      'kind',
      (v) => $enumDecode(
        _$VideoCandidateResponseKindEnumEnumMap,
        v,
        unknownValue: VideoCandidateResponseKindEnum.unknownDefaultOpenApi,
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

Map<String, dynamic> _$VideoCandidateResponseToJson(
  VideoCandidateResponse instance,
) => <String, dynamic>{
  'kind': _$VideoCandidateResponseKindEnumEnumMap[instance.kind]!,
  'reference': instance.reference.toJson(),
  'title': instance.title,
  'year': ?instance.year,
};

const _$VideoCandidateResponseKindEnumEnumMap = {
  VideoCandidateResponseKindEnum.series: 'series',
  VideoCandidateResponseKindEnum.unknownDefaultOpenApi:
      'unknown_default_open_api',
};
