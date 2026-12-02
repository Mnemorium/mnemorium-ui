// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_movie_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PostMovieRequestCWProxy {
  PostMovieRequest countryOfOrigin(String? countryOfOrigin);

  PostMovieRequest coverImageId(int? coverImageId);

  PostMovieRequest genres(List<String>? genres);

  PostMovieRequest name(String name);

  PostMovieRequest plot(String? plot);

  PostMovieRequest releaseDate(DateTime? releaseDate);

  PostMovieRequest videoId(int videoId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PostMovieRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PostMovieRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  PostMovieRequest call({
    String? countryOfOrigin,
    int? coverImageId,
    List<String>? genres,
    String name,
    String? plot,
    DateTime? releaseDate,
    int videoId,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPostMovieRequest.copyWith(...)` or call `instanceOfPostMovieRequest.copyWith.fieldName(value)` for a single field.
class _$PostMovieRequestCWProxyImpl implements _$PostMovieRequestCWProxy {
  const _$PostMovieRequestCWProxyImpl(this._value);

  final PostMovieRequest _value;

  @override
  PostMovieRequest countryOfOrigin(String? countryOfOrigin) =>
      call(countryOfOrigin: countryOfOrigin);

  @override
  PostMovieRequest coverImageId(int? coverImageId) =>
      call(coverImageId: coverImageId);

  @override
  PostMovieRequest genres(List<String>? genres) => call(genres: genres);

  @override
  PostMovieRequest name(String name) => call(name: name);

  @override
  PostMovieRequest plot(String? plot) => call(plot: plot);

  @override
  PostMovieRequest releaseDate(DateTime? releaseDate) =>
      call(releaseDate: releaseDate);

  @override
  PostMovieRequest videoId(int videoId) => call(videoId: videoId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PostMovieRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PostMovieRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PostMovieRequest call({
    Object? countryOfOrigin = const $CopyWithPlaceholder(),
    Object? coverImageId = const $CopyWithPlaceholder(),
    Object? genres = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? plot = const $CopyWithPlaceholder(),
    Object? releaseDate = const $CopyWithPlaceholder(),
    Object? videoId = const $CopyWithPlaceholder(),
  }) {
    return PostMovieRequest(
      countryOfOrigin: countryOfOrigin == const $CopyWithPlaceholder()
          ? _value.countryOfOrigin
          // ignore: cast_nullable_to_non_nullable
          : countryOfOrigin as String?,
      coverImageId: coverImageId == const $CopyWithPlaceholder()
          ? _value.coverImageId
          // ignore: cast_nullable_to_non_nullable
          : coverImageId as int?,
      genres: genres == const $CopyWithPlaceholder()
          ? _value.genres
          // ignore: cast_nullable_to_non_nullable
          : genres as List<String>?,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      plot: plot == const $CopyWithPlaceholder()
          ? _value.plot
          // ignore: cast_nullable_to_non_nullable
          : plot as String?,
      releaseDate: releaseDate == const $CopyWithPlaceholder()
          ? _value.releaseDate
          // ignore: cast_nullable_to_non_nullable
          : releaseDate as DateTime?,
      videoId: videoId == const $CopyWithPlaceholder() || videoId == null
          ? _value.videoId
          // ignore: cast_nullable_to_non_nullable
          : videoId as int,
    );
  }
}

extension $PostMovieRequestCopyWith on PostMovieRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPostMovieRequest.copyWith(...)` or `instanceOfPostMovieRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PostMovieRequestCWProxy get copyWith => _$PostMovieRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostMovieRequest _$PostMovieRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'PostMovieRequest',
      json,
      ($checkedConvert) {
        $checkKeys(json, requiredKeys: const ['name', 'video_id']);
        final val = PostMovieRequest(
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
            (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
          ),
          name: $checkedConvert('name', (v) => v as String),
          plot: $checkedConvert('plot', (v) => v as String?),
          releaseDate: $checkedConvert(
            'release_date',
            (v) => v == null ? null : DateTime.parse(v as String),
          ),
          videoId: $checkedConvert('video_id', (v) => (v as num).toInt()),
        );
        return val;
      },
      fieldKeyMap: const {
        'countryOfOrigin': 'country_of_origin',
        'coverImageId': 'cover_image_id',
        'releaseDate': 'release_date',
        'videoId': 'video_id',
      },
    );

Map<String, dynamic> _$PostMovieRequestToJson(PostMovieRequest instance) =>
    <String, dynamic>{
      'country_of_origin': ?instance.countryOfOrigin,
      'cover_image_id': ?instance.coverImageId,
      'genres': ?instance.genres,
      'name': instance.name,
      'plot': ?instance.plot,
      'release_date': ?instance.releaseDate?.toIso8601String(),
      'video_id': instance.videoId,
    };
