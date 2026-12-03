// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_metadata_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$VideoMetadataResponseCWProxy {
  VideoMetadataResponse airDate(DateTime? airDate);

  VideoMetadataResponse episode(int episode);

  VideoMetadataResponse kind(VideoMetadataResponseKindEnum kind);

  VideoMetadataResponse plot(String plot);

  VideoMetadataResponse season(int season);

  VideoMetadataResponse title(String title);

  VideoMetadataResponse countryOfOrigin(String? countryOfOrigin);

  VideoMetadataResponse genres(List<String> genres);

  VideoMetadataResponse releaseDate(DateTime? releaseDate);

  VideoMetadataResponse firstAirDate(DateTime? firstAirDate);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `VideoMetadataResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VideoMetadataResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  VideoMetadataResponse call({
    DateTime? airDate,
    int episode,
    VideoMetadataResponseKindEnum kind,
    String plot,
    int season,
    String title,
    String? countryOfOrigin,
    List<String> genres,
    DateTime? releaseDate,
    DateTime? firstAirDate,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfVideoMetadataResponse.copyWith(...)` or call `instanceOfVideoMetadataResponse.copyWith.fieldName(value)` for a single field.
class _$VideoMetadataResponseCWProxyImpl
    implements _$VideoMetadataResponseCWProxy {
  const _$VideoMetadataResponseCWProxyImpl(this._value);

  final VideoMetadataResponse _value;

  @override
  VideoMetadataResponse airDate(DateTime? airDate) => call(airDate: airDate);

  @override
  VideoMetadataResponse episode(int episode) => call(episode: episode);

  @override
  VideoMetadataResponse kind(VideoMetadataResponseKindEnum kind) =>
      call(kind: kind);

  @override
  VideoMetadataResponse plot(String plot) => call(plot: plot);

  @override
  VideoMetadataResponse season(int season) => call(season: season);

  @override
  VideoMetadataResponse title(String title) => call(title: title);

  @override
  VideoMetadataResponse countryOfOrigin(String? countryOfOrigin) =>
      call(countryOfOrigin: countryOfOrigin);

  @override
  VideoMetadataResponse genres(List<String> genres) => call(genres: genres);

  @override
  VideoMetadataResponse releaseDate(DateTime? releaseDate) =>
      call(releaseDate: releaseDate);

  @override
  VideoMetadataResponse firstAirDate(DateTime? firstAirDate) =>
      call(firstAirDate: firstAirDate);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `VideoMetadataResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VideoMetadataResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  VideoMetadataResponse call({
    Object? airDate = const $CopyWithPlaceholder(),
    Object? episode = const $CopyWithPlaceholder(),
    Object? kind = const $CopyWithPlaceholder(),
    Object? plot = const $CopyWithPlaceholder(),
    Object? season = const $CopyWithPlaceholder(),
    Object? title = const $CopyWithPlaceholder(),
    Object? countryOfOrigin = const $CopyWithPlaceholder(),
    Object? genres = const $CopyWithPlaceholder(),
    Object? releaseDate = const $CopyWithPlaceholder(),
    Object? firstAirDate = const $CopyWithPlaceholder(),
  }) {
    return VideoMetadataResponse(
      airDate: airDate == const $CopyWithPlaceholder()
          ? _value.airDate
          // ignore: cast_nullable_to_non_nullable
          : airDate as DateTime?,
      episode: episode == const $CopyWithPlaceholder() || episode == null
          ? _value.episode
          // ignore: cast_nullable_to_non_nullable
          : episode as int,
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as VideoMetadataResponseKindEnum,
      plot: plot == const $CopyWithPlaceholder() || plot == null
          ? _value.plot
          // ignore: cast_nullable_to_non_nullable
          : plot as String,
      season: season == const $CopyWithPlaceholder() || season == null
          ? _value.season
          // ignore: cast_nullable_to_non_nullable
          : season as int,
      title: title == const $CopyWithPlaceholder() || title == null
          ? _value.title
          // ignore: cast_nullable_to_non_nullable
          : title as String,
      countryOfOrigin: countryOfOrigin == const $CopyWithPlaceholder()
          ? _value.countryOfOrigin
          // ignore: cast_nullable_to_non_nullable
          : countryOfOrigin as String?,
      genres: genres == const $CopyWithPlaceholder() || genres == null
          ? _value.genres
          // ignore: cast_nullable_to_non_nullable
          : genres as List<String>,
      releaseDate: releaseDate == const $CopyWithPlaceholder()
          ? _value.releaseDate
          // ignore: cast_nullable_to_non_nullable
          : releaseDate as DateTime?,
      firstAirDate: firstAirDate == const $CopyWithPlaceholder()
          ? _value.firstAirDate
          // ignore: cast_nullable_to_non_nullable
          : firstAirDate as DateTime?,
    );
  }
}

extension $VideoMetadataResponseCopyWith on VideoMetadataResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfVideoMetadataResponse.copyWith(...)` or `instanceOfVideoMetadataResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$VideoMetadataResponseCWProxy get copyWith =>
      _$VideoMetadataResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VideoMetadataResponse _$VideoMetadataResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'VideoMetadataResponse',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'episode',
        'kind',
        'plot',
        'season',
        'title',
        'genres',
      ],
    );
    final val = VideoMetadataResponse(
      airDate: $checkedConvert(
        'air_date',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      episode: $checkedConvert('episode', (v) => (v as num).toInt()),
      kind: $checkedConvert(
        'kind',
        (v) => $enumDecode(
          _$VideoMetadataResponseKindEnumEnumMap,
          v,
          unknownValue: VideoMetadataResponseKindEnum.unknownDefaultOpenApi,
        ),
      ),
      plot: $checkedConvert('plot', (v) => v as String),
      season: $checkedConvert('season', (v) => (v as num).toInt()),
      title: $checkedConvert('title', (v) => v as String),
      countryOfOrigin: $checkedConvert(
        'country_of_origin',
        (v) => v as String?,
      ),
      genres: $checkedConvert(
        'genres',
        (v) => (v as List<dynamic>).map((e) => e as String).toList(),
      ),
      releaseDate: $checkedConvert(
        'release_date',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      firstAirDate: $checkedConvert(
        'first_air_date',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'airDate': 'air_date',
    'countryOfOrigin': 'country_of_origin',
    'releaseDate': 'release_date',
    'firstAirDate': 'first_air_date',
  },
);

Map<String, dynamic> _$VideoMetadataResponseToJson(
  VideoMetadataResponse instance,
) => <String, dynamic>{
  'air_date': ?instance.airDate?.toIso8601String(),
  'episode': instance.episode,
  'kind': _$VideoMetadataResponseKindEnumEnumMap[instance.kind]!,
  'plot': instance.plot,
  'season': instance.season,
  'title': instance.title,
  'country_of_origin': ?instance.countryOfOrigin,
  'genres': instance.genres,
  'release_date': ?instance.releaseDate?.toIso8601String(),
  'first_air_date': ?instance.firstAirDate?.toIso8601String(),
};

const _$VideoMetadataResponseKindEnumEnumMap = {
  VideoMetadataResponseKindEnum.series: 'series',
  VideoMetadataResponseKindEnum.unknownDefaultOpenApi:
      'unknown_default_open_api',
};
