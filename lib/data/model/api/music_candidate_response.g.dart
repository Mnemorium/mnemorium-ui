// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'music_candidate_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MusicCandidateResponseCWProxy {
  MusicCandidateResponse group(String? group);

  MusicCandidateResponse kind(MusicCandidateResponseKindEnum kind);

  MusicCandidateResponse reference(MusicReferenceResponse reference);

  MusicCandidateResponse title(String title);

  MusicCandidateResponse year(int? year);

  MusicCandidateResponse album(MusicReferenceResponse? album);

  MusicCandidateResponse mediums(List<MusicMediumResponse> mediums);

  MusicCandidateResponse status(String? status);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicCandidateResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicCandidateResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  MusicCandidateResponse call({
    String? group,
    MusicCandidateResponseKindEnum kind,
    MusicReferenceResponse reference,
    String title,
    int? year,
    MusicReferenceResponse? album,
    List<MusicMediumResponse> mediums,
    String? status,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMusicCandidateResponse.copyWith(...)` or call `instanceOfMusicCandidateResponse.copyWith.fieldName(value)` for a single field.
class _$MusicCandidateResponseCWProxyImpl
    implements _$MusicCandidateResponseCWProxy {
  const _$MusicCandidateResponseCWProxyImpl(this._value);

  final MusicCandidateResponse _value;

  @override
  MusicCandidateResponse group(String? group) => call(group: group);

  @override
  MusicCandidateResponse kind(MusicCandidateResponseKindEnum kind) =>
      call(kind: kind);

  @override
  MusicCandidateResponse reference(MusicReferenceResponse reference) =>
      call(reference: reference);

  @override
  MusicCandidateResponse title(String title) => call(title: title);

  @override
  MusicCandidateResponse year(int? year) => call(year: year);

  @override
  MusicCandidateResponse album(MusicReferenceResponse? album) =>
      call(album: album);

  @override
  MusicCandidateResponse mediums(List<MusicMediumResponse> mediums) =>
      call(mediums: mediums);

  @override
  MusicCandidateResponse status(String? status) => call(status: status);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicCandidateResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicCandidateResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MusicCandidateResponse call({
    Object? group = const $CopyWithPlaceholder(),
    Object? kind = const $CopyWithPlaceholder(),
    Object? reference = const $CopyWithPlaceholder(),
    Object? title = const $CopyWithPlaceholder(),
    Object? year = const $CopyWithPlaceholder(),
    Object? album = const $CopyWithPlaceholder(),
    Object? mediums = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
  }) {
    return MusicCandidateResponse(
      group: group == const $CopyWithPlaceholder()
          ? _value.group
          // ignore: cast_nullable_to_non_nullable
          : group as String?,
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as MusicCandidateResponseKindEnum,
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
      album: album == const $CopyWithPlaceholder()
          ? _value.album
          // ignore: cast_nullable_to_non_nullable
          : album as MusicReferenceResponse?,
      mediums: mediums == const $CopyWithPlaceholder() || mediums == null
          ? _value.mediums
          // ignore: cast_nullable_to_non_nullable
          : mediums as List<MusicMediumResponse>,
      status: status == const $CopyWithPlaceholder()
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as String?,
    );
  }
}

extension $MusicCandidateResponseCopyWith on MusicCandidateResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMusicCandidateResponse.copyWith(...)` or `instanceOfMusicCandidateResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MusicCandidateResponseCWProxy get copyWith =>
      _$MusicCandidateResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MusicCandidateResponse _$MusicCandidateResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MusicCandidateResponse', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['kind', 'reference', 'title', 'mediums'],
  );
  final val = MusicCandidateResponse(
    group: $checkedConvert('group', (v) => v as String?),
    kind: $checkedConvert(
      'kind',
      (v) => $enumDecode(
        _$MusicCandidateResponseKindEnumEnumMap,
        v,
        unknownValue: MusicCandidateResponseKindEnum.unknownDefaultOpenApi,
      ),
    ),
    reference: $checkedConvert(
      'reference',
      (v) => MusicReferenceResponse.fromJson(v as Map<String, dynamic>),
    ),
    title: $checkedConvert('title', (v) => v as String),
    year: $checkedConvert('year', (v) => (v as num?)?.toInt()),
    album: $checkedConvert(
      'album',
      (v) => v == null
          ? null
          : MusicReferenceResponse.fromJson(v as Map<String, dynamic>),
    ),
    mediums: $checkedConvert(
      'mediums',
      (v) => (v as List<dynamic>)
          .map((e) => MusicMediumResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    status: $checkedConvert('status', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$MusicCandidateResponseToJson(
  MusicCandidateResponse instance,
) => <String, dynamic>{
  'group': ?instance.group,
  'kind': _$MusicCandidateResponseKindEnumEnumMap[instance.kind]!,
  'reference': instance.reference.toJson(),
  'title': instance.title,
  'year': ?instance.year,
  'album': ?instance.album?.toJson(),
  'mediums': instance.mediums.map((e) => e.toJson()).toList(),
  'status': ?instance.status,
};

const _$MusicCandidateResponseKindEnumEnumMap = {
  MusicCandidateResponseKindEnum.release: 'release',
  MusicCandidateResponseKindEnum.unknownDefaultOpenApi:
      'unknown_default_open_api',
};
