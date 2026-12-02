// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'music_metadata_response_one_of.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MusicMetadataResponseOneOfCWProxy {
  MusicMetadataResponseOneOf artistCredits(
    List<ArtistCreditResponse> artistCredits,
  );

  MusicMetadataResponseOneOf editions(List<MusicEditionResponse> editions);

  MusicMetadataResponseOneOf firstReleaseDate(DateTime? firstReleaseDate);

  MusicMetadataResponseOneOf genres(List<String> genres);

  MusicMetadataResponseOneOf kind(MusicMetadataResponseOneOfKindEnum kind);

  MusicMetadataResponseOneOf productionType(String? productionType);

  MusicMetadataResponseOneOf title(String title);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicMetadataResponseOneOf(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicMetadataResponseOneOf(...).copyWith(id: 12, name: "My name")
  /// ```
  MusicMetadataResponseOneOf call({
    List<ArtistCreditResponse> artistCredits,
    List<MusicEditionResponse> editions,
    DateTime? firstReleaseDate,
    List<String> genres,
    MusicMetadataResponseOneOfKindEnum kind,
    String? productionType,
    String title,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMusicMetadataResponseOneOf.copyWith(...)` or call `instanceOfMusicMetadataResponseOneOf.copyWith.fieldName(value)` for a single field.
class _$MusicMetadataResponseOneOfCWProxyImpl
    implements _$MusicMetadataResponseOneOfCWProxy {
  const _$MusicMetadataResponseOneOfCWProxyImpl(this._value);

  final MusicMetadataResponseOneOf _value;

  @override
  MusicMetadataResponseOneOf artistCredits(
    List<ArtistCreditResponse> artistCredits,
  ) => call(artistCredits: artistCredits);

  @override
  MusicMetadataResponseOneOf editions(List<MusicEditionResponse> editions) =>
      call(editions: editions);

  @override
  MusicMetadataResponseOneOf firstReleaseDate(DateTime? firstReleaseDate) =>
      call(firstReleaseDate: firstReleaseDate);

  @override
  MusicMetadataResponseOneOf genres(List<String> genres) =>
      call(genres: genres);

  @override
  MusicMetadataResponseOneOf kind(MusicMetadataResponseOneOfKindEnum kind) =>
      call(kind: kind);

  @override
  MusicMetadataResponseOneOf productionType(String? productionType) =>
      call(productionType: productionType);

  @override
  MusicMetadataResponseOneOf title(String title) => call(title: title);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicMetadataResponseOneOf(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicMetadataResponseOneOf(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MusicMetadataResponseOneOf call({
    Object? artistCredits = const $CopyWithPlaceholder(),
    Object? editions = const $CopyWithPlaceholder(),
    Object? firstReleaseDate = const $CopyWithPlaceholder(),
    Object? genres = const $CopyWithPlaceholder(),
    Object? kind = const $CopyWithPlaceholder(),
    Object? productionType = const $CopyWithPlaceholder(),
    Object? title = const $CopyWithPlaceholder(),
  }) {
    return MusicMetadataResponseOneOf(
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
          : kind as MusicMetadataResponseOneOfKindEnum,
      productionType: productionType == const $CopyWithPlaceholder()
          ? _value.productionType
          // ignore: cast_nullable_to_non_nullable
          : productionType as String?,
      title: title == const $CopyWithPlaceholder() || title == null
          ? _value.title
          // ignore: cast_nullable_to_non_nullable
          : title as String,
    );
  }
}

extension $MusicMetadataResponseOneOfCopyWith on MusicMetadataResponseOneOf {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMusicMetadataResponseOneOf.copyWith(...)` or `instanceOfMusicMetadataResponseOneOf.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MusicMetadataResponseOneOfCWProxy get copyWith =>
      _$MusicMetadataResponseOneOfCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MusicMetadataResponseOneOf _$MusicMetadataResponseOneOfFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'MusicMetadataResponseOneOf',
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
      ],
    );
    final val = MusicMetadataResponseOneOf(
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
          _$MusicMetadataResponseOneOfKindEnumEnumMap,
          v,
          unknownValue:
              MusicMetadataResponseOneOfKindEnum.unknownDefaultOpenApi,
        ),
      ),
      productionType: $checkedConvert('production_type', (v) => v as String?),
      title: $checkedConvert('title', (v) => v as String),
    );
    return val;
  },
  fieldKeyMap: const {
    'artistCredits': 'artist_credits',
    'firstReleaseDate': 'first_release_date',
    'productionType': 'production_type',
  },
);

Map<String, dynamic> _$MusicMetadataResponseOneOfToJson(
  MusicMetadataResponseOneOf instance,
) => <String, dynamic>{
  'artist_credits': instance.artistCredits.map((e) => e.toJson()).toList(),
  'editions': instance.editions.map((e) => e.toJson()).toList(),
  'first_release_date': ?instance.firstReleaseDate?.toIso8601String(),
  'genres': instance.genres,
  'kind': _$MusicMetadataResponseOneOfKindEnumEnumMap[instance.kind]!,
  'production_type': ?instance.productionType,
  'title': instance.title,
};

const _$MusicMetadataResponseOneOfKindEnumEnumMap = {
  MusicMetadataResponseOneOfKindEnum.album: 'album',
  MusicMetadataResponseOneOfKindEnum.unknownDefaultOpenApi:
      'unknown_default_open_api',
};
