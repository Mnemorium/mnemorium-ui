// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'music_metadata_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MusicMetadataResponseCWProxy {
  MusicMetadataResponse artistCredits(List<ArtistCreditResponse> artistCredits);

  MusicMetadataResponse editions(List<MusicEditionResponse> editions);

  MusicMetadataResponse firstReleaseDate(DateTime? firstReleaseDate);

  MusicMetadataResponse genres(List<String> genres);

  MusicMetadataResponse kind(MusicMetadataResponseKindEnum kind);

  MusicMetadataResponse productionType(String? productionType);

  MusicMetadataResponse title(String title);

  MusicMetadataResponse isrcs(List<String> isrcs);

  MusicMetadataResponse album(MusicReferenceResponse? album);

  MusicMetadataResponse edition(MusicEditionResponse edition);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicMetadataResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicMetadataResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  MusicMetadataResponse call({
    List<ArtistCreditResponse> artistCredits,
    List<MusicEditionResponse> editions,
    DateTime? firstReleaseDate,
    List<String> genres,
    MusicMetadataResponseKindEnum kind,
    String? productionType,
    String title,
    List<String> isrcs,
    MusicReferenceResponse? album,
    MusicEditionResponse edition,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMusicMetadataResponse.copyWith(...)` or call `instanceOfMusicMetadataResponse.copyWith.fieldName(value)` for a single field.
class _$MusicMetadataResponseCWProxyImpl
    implements _$MusicMetadataResponseCWProxy {
  const _$MusicMetadataResponseCWProxyImpl(this._value);

  final MusicMetadataResponse _value;

  @override
  MusicMetadataResponse artistCredits(
    List<ArtistCreditResponse> artistCredits,
  ) => call(artistCredits: artistCredits);

  @override
  MusicMetadataResponse editions(List<MusicEditionResponse> editions) =>
      call(editions: editions);

  @override
  MusicMetadataResponse firstReleaseDate(DateTime? firstReleaseDate) =>
      call(firstReleaseDate: firstReleaseDate);

  @override
  MusicMetadataResponse genres(List<String> genres) => call(genres: genres);

  @override
  MusicMetadataResponse kind(MusicMetadataResponseKindEnum kind) =>
      call(kind: kind);

  @override
  MusicMetadataResponse productionType(String? productionType) =>
      call(productionType: productionType);

  @override
  MusicMetadataResponse title(String title) => call(title: title);

  @override
  MusicMetadataResponse isrcs(List<String> isrcs) => call(isrcs: isrcs);

  @override
  MusicMetadataResponse album(MusicReferenceResponse? album) =>
      call(album: album);

  @override
  MusicMetadataResponse edition(MusicEditionResponse edition) =>
      call(edition: edition);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicMetadataResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicMetadataResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MusicMetadataResponse call({
    Object? artistCredits = const $CopyWithPlaceholder(),
    Object? editions = const $CopyWithPlaceholder(),
    Object? firstReleaseDate = const $CopyWithPlaceholder(),
    Object? genres = const $CopyWithPlaceholder(),
    Object? kind = const $CopyWithPlaceholder(),
    Object? productionType = const $CopyWithPlaceholder(),
    Object? title = const $CopyWithPlaceholder(),
    Object? isrcs = const $CopyWithPlaceholder(),
    Object? album = const $CopyWithPlaceholder(),
    Object? edition = const $CopyWithPlaceholder(),
  }) {
    return MusicMetadataResponse(
      artistCredits:
          artistCredits == const $CopyWithPlaceholder() || artistCredits == null
          ? _value.artistCredits
          // ignore: cast_nullable_to_non_nullable
          : artistCredits as List<ArtistCreditResponse>,
      editions: editions == const $CopyWithPlaceholder() || editions == null
          ? _value.editions
          // ignore: cast_nullable_to_non_nullable
          : editions as List<MusicEditionResponse>,
      firstReleaseDate: firstReleaseDate == const $CopyWithPlaceholder()
          ? _value.firstReleaseDate
          // ignore: cast_nullable_to_non_nullable
          : firstReleaseDate as DateTime?,
      genres: genres == const $CopyWithPlaceholder() || genres == null
          ? _value.genres
          // ignore: cast_nullable_to_non_nullable
          : genres as List<String>,
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as MusicMetadataResponseKindEnum,
      productionType: productionType == const $CopyWithPlaceholder()
          ? _value.productionType
          // ignore: cast_nullable_to_non_nullable
          : productionType as String?,
      title: title == const $CopyWithPlaceholder() || title == null
          ? _value.title
          // ignore: cast_nullable_to_non_nullable
          : title as String,
      isrcs: isrcs == const $CopyWithPlaceholder() || isrcs == null
          ? _value.isrcs
          // ignore: cast_nullable_to_non_nullable
          : isrcs as List<String>,
      album: album == const $CopyWithPlaceholder()
          ? _value.album
          // ignore: cast_nullable_to_non_nullable
          : album as MusicReferenceResponse?,
      edition: edition == const $CopyWithPlaceholder() || edition == null
          ? _value.edition
          // ignore: cast_nullable_to_non_nullable
          : edition as MusicEditionResponse,
    );
  }
}

extension $MusicMetadataResponseCopyWith on MusicMetadataResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMusicMetadataResponse.copyWith(...)` or `instanceOfMusicMetadataResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MusicMetadataResponseCWProxy get copyWith =>
      _$MusicMetadataResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MusicMetadataResponse _$MusicMetadataResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'MusicMetadataResponse',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'artist_credits',
        'editions',
        'genres',
        'kind',
        'title',
        'isrcs',
        'edition',
      ],
    );
    final val = MusicMetadataResponse(
      artistCredits: $checkedConvert(
        'artist_credits',
        (v) => (v as List<dynamic>)
            .map(
              (e) => ArtistCreditResponse.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      ),
      editions: $checkedConvert(
        'editions',
        (v) => (v as List<dynamic>)
            .map(
              (e) => MusicEditionResponse.fromJson(e as Map<String, dynamic>),
            )
            .toList(),
      ),
      firstReleaseDate: $checkedConvert(
        'first_release_date',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      genres: $checkedConvert(
        'genres',
        (v) => (v as List<dynamic>).map((e) => e as String).toList(),
      ),
      kind: $checkedConvert(
        'kind',
        (v) => $enumDecode(
          _$MusicMetadataResponseKindEnumEnumMap,
          v,
          unknownValue: MusicMetadataResponseKindEnum.unknownDefaultOpenApi,
        ),
      ),
      productionType: $checkedConvert('production_type', (v) => v as String?),
      title: $checkedConvert('title', (v) => v as String),
      isrcs: $checkedConvert(
        'isrcs',
        (v) => (v as List<dynamic>).map((e) => e as String).toList(),
      ),
      album: $checkedConvert(
        'album',
        (v) => v == null
            ? null
            : MusicReferenceResponse.fromJson(v as Map<String, dynamic>),
      ),
      edition: $checkedConvert(
        'edition',
        (v) => MusicEditionResponse.fromJson(v as Map<String, dynamic>),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'artistCredits': 'artist_credits',
    'firstReleaseDate': 'first_release_date',
    'productionType': 'production_type',
  },
);

Map<String, dynamic> _$MusicMetadataResponseToJson(
  MusicMetadataResponse instance,
) => <String, dynamic>{
  'artist_credits': instance.artistCredits.map((e) => e.toJson()).toList(),
  'editions': instance.editions.map((e) => e.toJson()).toList(),
  'first_release_date': ?instance.firstReleaseDate?.toIso8601String(),
  'genres': instance.genres,
  'kind': _$MusicMetadataResponseKindEnumEnumMap[instance.kind]!,
  'production_type': ?instance.productionType,
  'title': instance.title,
  'isrcs': instance.isrcs,
  'album': ?instance.album?.toJson(),
  'edition': instance.edition.toJson(),
};

const _$MusicMetadataResponseKindEnumEnumMap = {
  MusicMetadataResponseKindEnum.release: 'release',
  MusicMetadataResponseKindEnum.unknownDefaultOpenApi:
      'unknown_default_open_api',
};
