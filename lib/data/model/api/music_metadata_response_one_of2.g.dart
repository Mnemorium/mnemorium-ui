// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'music_metadata_response_one_of2.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MusicMetadataResponseOneOf2CWProxy {
  MusicMetadataResponseOneOf2 album(MusicReferenceResponse? album);

  MusicMetadataResponseOneOf2 artistCredits(
    List<ArtistCreditResponse> artistCredits,
  );

  MusicMetadataResponseOneOf2 edition(MusicEditionResponse edition);

  MusicMetadataResponseOneOf2 genres(List<String> genres);

  MusicMetadataResponseOneOf2 kind(MusicMetadataResponseOneOf2KindEnum kind);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicMetadataResponseOneOf2(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicMetadataResponseOneOf2(...).copyWith(id: 12, name: "My name")
  /// ```
  MusicMetadataResponseOneOf2 call({
    MusicReferenceResponse? album,
    List<ArtistCreditResponse> artistCredits,
    MusicEditionResponse edition,
    List<String> genres,
    MusicMetadataResponseOneOf2KindEnum kind,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMusicMetadataResponseOneOf2.copyWith(...)` or call `instanceOfMusicMetadataResponseOneOf2.copyWith.fieldName(value)` for a single field.
class _$MusicMetadataResponseOneOf2CWProxyImpl
    implements _$MusicMetadataResponseOneOf2CWProxy {
  const _$MusicMetadataResponseOneOf2CWProxyImpl(this._value);

  final MusicMetadataResponseOneOf2 _value;

  @override
  MusicMetadataResponseOneOf2 album(MusicReferenceResponse? album) =>
      call(album: album);

  @override
  MusicMetadataResponseOneOf2 artistCredits(
    List<ArtistCreditResponse> artistCredits,
  ) => call(artistCredits: artistCredits);

  @override
  MusicMetadataResponseOneOf2 edition(MusicEditionResponse edition) =>
      call(edition: edition);

  @override
  MusicMetadataResponseOneOf2 genres(List<String> genres) =>
      call(genres: genres);

  @override
  MusicMetadataResponseOneOf2 kind(MusicMetadataResponseOneOf2KindEnum kind) =>
      call(kind: kind);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicMetadataResponseOneOf2(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicMetadataResponseOneOf2(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MusicMetadataResponseOneOf2 call({
    Object? album = const $CopyWithPlaceholder(),
    Object? artistCredits = const $CopyWithPlaceholder(),
    Object? edition = const $CopyWithPlaceholder(),
    Object? genres = const $CopyWithPlaceholder(),
    Object? kind = const $CopyWithPlaceholder(),
  }) {
    return MusicMetadataResponseOneOf2(
      album: album == const $CopyWithPlaceholder()
          ? _value.album
          // ignore: cast_nullable_to_non_nullable
          : album as MusicReferenceResponse?,
      artistCredits:
          artistCredits == const $CopyWithPlaceholder() || artistCredits == null
          ? _value.artistCredits
          // ignore: cast_nullable_to_non_nullable
          : artistCredits as List<ArtistCreditResponse>,
      edition: edition == const $CopyWithPlaceholder() || edition == null
          ? _value.edition
          // ignore: cast_nullable_to_non_nullable
          : edition as MusicEditionResponse,
      genres: genres == const $CopyWithPlaceholder() || genres == null
          ? _value.genres
          // ignore: cast_nullable_to_non_nullable
          : genres as List<String>,
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as MusicMetadataResponseOneOf2KindEnum,
    );
  }
}

extension $MusicMetadataResponseOneOf2CopyWith on MusicMetadataResponseOneOf2 {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMusicMetadataResponseOneOf2.copyWith(...)` or `instanceOfMusicMetadataResponseOneOf2.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MusicMetadataResponseOneOf2CWProxy get copyWith =>
      _$MusicMetadataResponseOneOf2CWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MusicMetadataResponseOneOf2 _$MusicMetadataResponseOneOf2FromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MusicMetadataResponseOneOf2', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['artist_credits', 'edition', 'genres', 'kind'],
  );
  final val = MusicMetadataResponseOneOf2(
    album: $checkedConvert(
      'album',
      (v) => v == null
          ? null
          : MusicReferenceResponse.fromJson(v as Map<String, dynamic>),
    ),
    artistCredits: $checkedConvert(
      'artist_credits',
      (v) => (v as List<dynamic>)
          .map((e) => ArtistCreditResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    edition: $checkedConvert(
      'edition',
      (v) => MusicEditionResponse.fromJson(v as Map<String, dynamic>),
    ),
    genres: $checkedConvert(
      'genres',
      (v) => (v as List<dynamic>).map((e) => e as String).toList(),
    ),
    kind: $checkedConvert(
      'kind',
      (v) => $enumDecode(
        _$MusicMetadataResponseOneOf2KindEnumEnumMap,
        v,
        unknownValue: MusicMetadataResponseOneOf2KindEnum.unknownDefaultOpenApi,
      ),
    ),
  );
  return val;
}, fieldKeyMap: const {'artistCredits': 'artist_credits'});

Map<String, dynamic> _$MusicMetadataResponseOneOf2ToJson(
  MusicMetadataResponseOneOf2 instance,
) => <String, dynamic>{
  'album': ?instance.album?.toJson(),
  'artist_credits': instance.artistCredits.map((e) => e.toJson()).toList(),
  'edition': instance.edition.toJson(),
  'genres': instance.genres,
  'kind': _$MusicMetadataResponseOneOf2KindEnumEnumMap[instance.kind]!,
};

const _$MusicMetadataResponseOneOf2KindEnumEnumMap = {
  MusicMetadataResponseOneOf2KindEnum.release: 'release',
  MusicMetadataResponseOneOf2KindEnum.unknownDefaultOpenApi:
      'unknown_default_open_api',
};
