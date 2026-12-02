// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MovieResponseCWProxy {
  MovieResponse links(MovieLinks links);

  MovieResponse countryOfOrigin(String? countryOfOrigin);

  MovieResponse coverImageId(int? coverImageId);

  MovieResponse genres(List<String> genres);

  MovieResponse id(int id);

  MovieResponse name(String name);

  MovieResponse plot(String plot);

  MovieResponse releaseDate(DateTime? releaseDate);

  MovieResponse video(VideoResponse video);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MovieResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MovieResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  MovieResponse call({
    MovieLinks links,
    String? countryOfOrigin,
    int? coverImageId,
    List<String> genres,
    int id,
    String name,
    String plot,
    DateTime? releaseDate,
    VideoResponse video,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMovieResponse.copyWith(...)` or call `instanceOfMovieResponse.copyWith.fieldName(value)` for a single field.
class _$MovieResponseCWProxyImpl implements _$MovieResponseCWProxy {
  const _$MovieResponseCWProxyImpl(this._value);

  final MovieResponse _value;

  @override
  MovieResponse links(MovieLinks links) => call(links: links);

  @override
  MovieResponse countryOfOrigin(String? countryOfOrigin) =>
      call(countryOfOrigin: countryOfOrigin);

  @override
  MovieResponse coverImageId(int? coverImageId) =>
      call(coverImageId: coverImageId);

  @override
  MovieResponse genres(List<String> genres) => call(genres: genres);

  @override
  MovieResponse id(int id) => call(id: id);

  @override
  MovieResponse name(String name) => call(name: name);

  @override
  MovieResponse plot(String plot) => call(plot: plot);

  @override
  MovieResponse releaseDate(DateTime? releaseDate) =>
      call(releaseDate: releaseDate);

  @override
  MovieResponse video(VideoResponse video) => call(video: video);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MovieResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MovieResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MovieResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? countryOfOrigin = const $CopyWithPlaceholder(),
    Object? coverImageId = const $CopyWithPlaceholder(),
    Object? genres = const $CopyWithPlaceholder(),
    Object? id = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? plot = const $CopyWithPlaceholder(),
    Object? releaseDate = const $CopyWithPlaceholder(),
    Object? video = const $CopyWithPlaceholder(),
  }) {
    return MovieResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as MovieLinks,
      countryOfOrigin: countryOfOrigin == const $CopyWithPlaceholder()
          ? _value.countryOfOrigin
          // ignore: cast_nullable_to_non_nullable
          : countryOfOrigin as String?,
      coverImageId: coverImageId == const $CopyWithPlaceholder()
          ? _value.coverImageId
          // ignore: cast_nullable_to_non_nullable
          : coverImageId as int?,
      genres: genres == const $CopyWithPlaceholder() || genres == null
          ? _value.genres
          // ignore: cast_nullable_to_non_nullable
          : genres as List<String>,
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      plot: plot == const $CopyWithPlaceholder() || plot == null
          ? _value.plot
          // ignore: cast_nullable_to_non_nullable
          : plot as String,
      releaseDate: releaseDate == const $CopyWithPlaceholder()
          ? _value.releaseDate
          // ignore: cast_nullable_to_non_nullable
          : releaseDate as DateTime?,
      video: video == const $CopyWithPlaceholder() || video == null
          ? _value.video
          // ignore: cast_nullable_to_non_nullable
          : video as VideoResponse,
    );
  }
}

extension $MovieResponseCopyWith on MovieResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMovieResponse.copyWith(...)` or `instanceOfMovieResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MovieResponseCWProxy get copyWith => _$MovieResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MovieResponse _$MovieResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'MovieResponse',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            '_links',
            'genres',
            'id',
            'name',
            'plot',
            'video',
          ],
        );
        final val = MovieResponse(
          links: $checkedConvert(
            '_links',
            (v) => MovieLinks.fromJson(v as Map<String, dynamic>),
          ),
          countryOfOrigin: $checkedConvert(
            'country_of_origin',
            (v) => v as String?,
          ),
          coverImageId: $checkedConvert(
            'cover_image_id',
            (v) => (v as num?)?.toInt(),
          ),
          genres: $checkedConvert(
            'genres',
            (v) => (v as List<dynamic>).map((e) => e as String).toList(),
          ),
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          name: $checkedConvert('name', (v) => v as String),
          plot: $checkedConvert('plot', (v) => v as String),
          releaseDate: $checkedConvert(
            'release_date',
            (v) => v == null ? null : DateTime.parse(v as String),
          ),
          video: $checkedConvert(
            'video',
            (v) => VideoResponse.fromJson(v as Map<String, dynamic>),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'links': '_links',
        'countryOfOrigin': 'country_of_origin',
        'coverImageId': 'cover_image_id',
        'releaseDate': 'release_date',
      },
    );

Map<String, dynamic> _$MovieResponseToJson(MovieResponse instance) =>
    <String, dynamic>{
      '_links': instance.links.toJson(),
      'country_of_origin': ?instance.countryOfOrigin,
      'cover_image_id': ?instance.coverImageId,
      'genres': instance.genres,
      'id': instance.id,
      'name': instance.name,
      'plot': instance.plot,
      'release_date': ?instance.releaseDate?.toIso8601String(),
      'video': instance.video.toJson(),
    };
