// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'music_candidate_response_one_of.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MusicCandidateResponseOneOfCWProxy {
  MusicCandidateResponseOneOf group(String? group);

  MusicCandidateResponseOneOf kind(MusicCandidateResponseOneOfKindEnum kind);

  MusicCandidateResponseOneOf reference(MusicReferenceResponse reference);

  MusicCandidateResponseOneOf title(String title);

  MusicCandidateResponseOneOf year(int? year);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicCandidateResponseOneOf(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicCandidateResponseOneOf(...).copyWith(id: 12, name: "My name")
  /// ```
  MusicCandidateResponseOneOf call({
    String? group,
    MusicCandidateResponseOneOfKindEnum kind,
    MusicReferenceResponse reference,
    String title,
    int? year,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMusicCandidateResponseOneOf.copyWith(...)` or call `instanceOfMusicCandidateResponseOneOf.copyWith.fieldName(value)` for a single field.
class _$MusicCandidateResponseOneOfCWProxyImpl
    implements _$MusicCandidateResponseOneOfCWProxy {
  const _$MusicCandidateResponseOneOfCWProxyImpl(this._value);

  final MusicCandidateResponseOneOf _value;

  @override
  MusicCandidateResponseOneOf group(String? group) => call(group: group);

  @override
  MusicCandidateResponseOneOf kind(MusicCandidateResponseOneOfKindEnum kind) =>
      call(kind: kind);

  @override
  MusicCandidateResponseOneOf reference(MusicReferenceResponse reference) =>
      call(reference: reference);

  @override
  MusicCandidateResponseOneOf title(String title) => call(title: title);

  @override
  MusicCandidateResponseOneOf year(int? year) => call(year: year);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicCandidateResponseOneOf(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicCandidateResponseOneOf(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MusicCandidateResponseOneOf call({
    Object? group = const $CopyWithPlaceholder(),
    Object? kind = const $CopyWithPlaceholder(),
    Object? reference = const $CopyWithPlaceholder(),
    Object? title = const $CopyWithPlaceholder(),
    Object? year = const $CopyWithPlaceholder(),
  }) {
    return MusicCandidateResponseOneOf(
      group: group == const $CopyWithPlaceholder()
          ? _value.group
          // ignore: cast_nullable_to_non_nullable
          : group as String?,
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as MusicCandidateResponseOneOfKindEnum,
      reference: reference == const $CopyWithPlaceholder() || reference == null
          ? _value.reference
          // ignore: cast_nullable_to_non_nullable
          : reference as MusicReferenceResponse,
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

extension $MusicCandidateResponseOneOfCopyWith on MusicCandidateResponseOneOf {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMusicCandidateResponseOneOf.copyWith(...)` or `instanceOfMusicCandidateResponseOneOf.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MusicCandidateResponseOneOfCWProxy get copyWith =>
      _$MusicCandidateResponseOneOfCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MusicCandidateResponseOneOf _$MusicCandidateResponseOneOfFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MusicCandidateResponseOneOf', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['kind', 'reference', 'title']);
  final val = MusicCandidateResponseOneOf(
    group: $checkedConvert('group', (v) => v as String?),
    kind: $checkedConvert(
      'kind',
      (v) => $enumDecode(
        _$MusicCandidateResponseOneOfKindEnumEnumMap,
        v,
        unknownValue: MusicCandidateResponseOneOfKindEnum.unknownDefaultOpenApi,
      ),
    ),
    reference: $checkedConvert(
      'reference',
      (v) => MusicReferenceResponse.fromJson(v as Map<String, dynamic>),
    ),
    title: $checkedConvert('title', (v) => v as String),
    year: $checkedConvert('year', (v) => (v as num?)?.toInt()),
  );
  return val;
});

Map<String, dynamic> _$MusicCandidateResponseOneOfToJson(
  MusicCandidateResponseOneOf instance,
) => <String, dynamic>{
  'group': ?instance.group,
  'kind': _$MusicCandidateResponseOneOfKindEnumEnumMap[instance.kind]!,
  'reference': instance.reference.toJson(),
  'title': instance.title,
  'year': ?instance.year,
};

const _$MusicCandidateResponseOneOfKindEnumEnumMap = {
  MusicCandidateResponseOneOfKindEnum.album: 'album',
  MusicCandidateResponseOneOfKindEnum.unknownDefaultOpenApi:
      'unknown_default_open_api',
};
