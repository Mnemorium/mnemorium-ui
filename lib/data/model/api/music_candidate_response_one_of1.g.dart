// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'music_candidate_response_one_of1.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MusicCandidateResponseOneOf1CWProxy {
  MusicCandidateResponseOneOf1 group(String? group);

  MusicCandidateResponseOneOf1 kind(MusicCandidateResponseOneOf1KindEnum kind);

  MusicCandidateResponseOneOf1 reference(MusicReferenceResponse reference);

  MusicCandidateResponseOneOf1 title(String title);

  MusicCandidateResponseOneOf1 year(int? year);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicCandidateResponseOneOf1(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicCandidateResponseOneOf1(...).copyWith(id: 12, name: "My name")
  /// ```
  MusicCandidateResponseOneOf1 call({
    String? group,
    MusicCandidateResponseOneOf1KindEnum kind,
    MusicReferenceResponse reference,
    String title,
    int? year,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMusicCandidateResponseOneOf1.copyWith(...)` or call `instanceOfMusicCandidateResponseOneOf1.copyWith.fieldName(value)` for a single field.
class _$MusicCandidateResponseOneOf1CWProxyImpl
    implements _$MusicCandidateResponseOneOf1CWProxy {
  const _$MusicCandidateResponseOneOf1CWProxyImpl(this._value);

  final MusicCandidateResponseOneOf1 _value;

  @override
  MusicCandidateResponseOneOf1 group(String? group) => call(group: group);

  @override
  MusicCandidateResponseOneOf1 kind(
    MusicCandidateResponseOneOf1KindEnum kind,
  ) => call(kind: kind);

  @override
  MusicCandidateResponseOneOf1 reference(MusicReferenceResponse reference) =>
      call(reference: reference);

  @override
  MusicCandidateResponseOneOf1 title(String title) => call(title: title);

  @override
  MusicCandidateResponseOneOf1 year(int? year) => call(year: year);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicCandidateResponseOneOf1(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicCandidateResponseOneOf1(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MusicCandidateResponseOneOf1 call({
    Object? group = const $CopyWithPlaceholder(),
    Object? kind = const $CopyWithPlaceholder(),
    Object? reference = const $CopyWithPlaceholder(),
    Object? title = const $CopyWithPlaceholder(),
    Object? year = const $CopyWithPlaceholder(),
  }) {
    return MusicCandidateResponseOneOf1(
      group: group == const $CopyWithPlaceholder()
          ? _value.group
          // ignore: cast_nullable_to_non_nullable
          : group as String?,
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as MusicCandidateResponseOneOf1KindEnum,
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

extension $MusicCandidateResponseOneOf1CopyWith
    on MusicCandidateResponseOneOf1 {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMusicCandidateResponseOneOf1.copyWith(...)` or `instanceOfMusicCandidateResponseOneOf1.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MusicCandidateResponseOneOf1CWProxy get copyWith =>
      _$MusicCandidateResponseOneOf1CWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MusicCandidateResponseOneOf1 _$MusicCandidateResponseOneOf1FromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MusicCandidateResponseOneOf1', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['kind', 'reference', 'title']);
  final val = MusicCandidateResponseOneOf1(
    group: $checkedConvert('group', (v) => v as String?),
    kind: $checkedConvert(
      'kind',
      (v) => $enumDecode(
        _$MusicCandidateResponseOneOf1KindEnumEnumMap,
        v,
        unknownValue:
            MusicCandidateResponseOneOf1KindEnum.unknownDefaultOpenApi,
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

Map<String, dynamic> _$MusicCandidateResponseOneOf1ToJson(
  MusicCandidateResponseOneOf1 instance,
) => <String, dynamic>{
  'group': ?instance.group,
  'kind': _$MusicCandidateResponseOneOf1KindEnumEnumMap[instance.kind]!,
  'reference': instance.reference.toJson(),
  'title': instance.title,
  'year': ?instance.year,
};

const _$MusicCandidateResponseOneOf1KindEnumEnumMap = {
  MusicCandidateResponseOneOf1KindEnum.recording: 'recording',
  MusicCandidateResponseOneOf1KindEnum.unknownDefaultOpenApi:
      'unknown_default_open_api',
};
