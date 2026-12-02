// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'music_candidate_response_one_of2.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MusicCandidateResponseOneOf2CWProxy {
  MusicCandidateResponseOneOf2 album(MusicReferenceResponse? album);

  MusicCandidateResponseOneOf2 group(String? group);

  MusicCandidateResponseOneOf2 kind(MusicCandidateResponseOneOf2KindEnum kind);

  MusicCandidateResponseOneOf2 mediums(List<MusicMediumResponse> mediums);

  MusicCandidateResponseOneOf2 reference(MusicReferenceResponse reference);

  MusicCandidateResponseOneOf2 status(String? status);

  MusicCandidateResponseOneOf2 title(String title);

  MusicCandidateResponseOneOf2 year(int? year);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicCandidateResponseOneOf2(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicCandidateResponseOneOf2(...).copyWith(id: 12, name: "My name")
  /// ```
  MusicCandidateResponseOneOf2 call({
    MusicReferenceResponse? album,
    String? group,
    MusicCandidateResponseOneOf2KindEnum kind,
    List<MusicMediumResponse> mediums,
    MusicReferenceResponse reference,
    String? status,
    String title,
    int? year,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMusicCandidateResponseOneOf2.copyWith(...)` or call `instanceOfMusicCandidateResponseOneOf2.copyWith.fieldName(value)` for a single field.
class _$MusicCandidateResponseOneOf2CWProxyImpl
    implements _$MusicCandidateResponseOneOf2CWProxy {
  const _$MusicCandidateResponseOneOf2CWProxyImpl(this._value);

  final MusicCandidateResponseOneOf2 _value;

  @override
  MusicCandidateResponseOneOf2 album(MusicReferenceResponse? album) =>
      call(album: album);

  @override
  MusicCandidateResponseOneOf2 group(String? group) => call(group: group);

  @override
  MusicCandidateResponseOneOf2 kind(
    MusicCandidateResponseOneOf2KindEnum kind,
  ) => call(kind: kind);

  @override
  MusicCandidateResponseOneOf2 mediums(List<MusicMediumResponse> mediums) =>
      call(mediums: mediums);

  @override
  MusicCandidateResponseOneOf2 reference(MusicReferenceResponse reference) =>
      call(reference: reference);

  @override
  MusicCandidateResponseOneOf2 status(String? status) => call(status: status);

  @override
  MusicCandidateResponseOneOf2 title(String title) => call(title: title);

  @override
  MusicCandidateResponseOneOf2 year(int? year) => call(year: year);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicCandidateResponseOneOf2(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicCandidateResponseOneOf2(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MusicCandidateResponseOneOf2 call({
    Object? album = const $CopyWithPlaceholder(),
    Object? group = const $CopyWithPlaceholder(),
    Object? kind = const $CopyWithPlaceholder(),
    Object? mediums = const $CopyWithPlaceholder(),
    Object? reference = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? title = const $CopyWithPlaceholder(),
    Object? year = const $CopyWithPlaceholder(),
  }) {
    return MusicCandidateResponseOneOf2(
      album: album == const $CopyWithPlaceholder()
          ? _value.album
          // ignore: cast_nullable_to_non_nullable
          : album as MusicReferenceResponse?,
      group: group == const $CopyWithPlaceholder()
          ? _value.group
          // ignore: cast_nullable_to_non_nullable
          : group as String?,
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as MusicCandidateResponseOneOf2KindEnum,
      mediums: mediums == const $CopyWithPlaceholder() || mediums == null
          ? _value.mediums
          // ignore: cast_nullable_to_non_nullable
          : mediums as List<MusicMediumResponse>,
      reference: reference == const $CopyWithPlaceholder() || reference == null
          ? _value.reference
          // ignore: cast_nullable_to_non_nullable
          : reference as MusicReferenceResponse,
      status: status == const $CopyWithPlaceholder()
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as String?,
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

extension $MusicCandidateResponseOneOf2CopyWith
    on MusicCandidateResponseOneOf2 {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMusicCandidateResponseOneOf2.copyWith(...)` or `instanceOfMusicCandidateResponseOneOf2.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MusicCandidateResponseOneOf2CWProxy get copyWith =>
      _$MusicCandidateResponseOneOf2CWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MusicCandidateResponseOneOf2 _$MusicCandidateResponseOneOf2FromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MusicCandidateResponseOneOf2', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['kind', 'mediums', 'reference', 'title'],
  );
  final val = MusicCandidateResponseOneOf2(
    album: $checkedConvert(
      'album',
      (v) => v == null
          ? null
          : MusicReferenceResponse.fromJson(v as Map<String, dynamic>),
    ),
    group: $checkedConvert('group', (v) => v as String?),
    kind: $checkedConvert(
      'kind',
      (v) => $enumDecode(
        _$MusicCandidateResponseOneOf2KindEnumEnumMap,
        v,
        unknownValue:
            MusicCandidateResponseOneOf2KindEnum.unknownDefaultOpenApi,
      ),
    ),
    mediums: $checkedConvert(
      'mediums',
      (v) => (v as List<dynamic>)
          .map((e) => MusicMediumResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    reference: $checkedConvert(
      'reference',
      (v) => MusicReferenceResponse.fromJson(v as Map<String, dynamic>),
    ),
    status: $checkedConvert('status', (v) => v as String?),
    title: $checkedConvert('title', (v) => v as String),
    year: $checkedConvert('year', (v) => (v as num?)?.toInt()),
  );
  return val;
});

Map<String, dynamic> _$MusicCandidateResponseOneOf2ToJson(
  MusicCandidateResponseOneOf2 instance,
) => <String, dynamic>{
  'album': ?instance.album?.toJson(),
  'group': ?instance.group,
  'kind': _$MusicCandidateResponseOneOf2KindEnumEnumMap[instance.kind]!,
  'mediums': instance.mediums.map((e) => e.toJson()).toList(),
  'reference': instance.reference.toJson(),
  'status': ?instance.status,
  'title': instance.title,
  'year': ?instance.year,
};

const _$MusicCandidateResponseOneOf2KindEnumEnumMap = {
  MusicCandidateResponseOneOf2KindEnum.release: 'release',
  MusicCandidateResponseOneOf2KindEnum.unknownDefaultOpenApi:
      'unknown_default_open_api',
};
