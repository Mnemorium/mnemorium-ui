// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patch_movie_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PatchMovieRequestCWProxy {
  PatchMovieRequest countryOfOrigin(String? countryOfOrigin);

  PatchMovieRequest coverImageId(int? coverImageId);

  PatchMovieRequest genres(List<String>? genres);

  PatchMovieRequest name(String? name);

  PatchMovieRequest plot(String? plot);

  PatchMovieRequest releaseDate(DateTime? releaseDate);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PatchMovieRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PatchMovieRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  PatchMovieRequest call({
    String? countryOfOrigin,
    int? coverImageId,
    List<String>? genres,
    String? name,
    String? plot,
    DateTime? releaseDate,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPatchMovieRequest.copyWith(...)` or call `instanceOfPatchMovieRequest.copyWith.fieldName(value)` for a single field.
class _$PatchMovieRequestCWProxyImpl implements _$PatchMovieRequestCWProxy {
  const _$PatchMovieRequestCWProxyImpl(this._value);

  final PatchMovieRequest _value;

  @override
  PatchMovieRequest countryOfOrigin(String? countryOfOrigin) =>
      call(countryOfOrigin: countryOfOrigin);

  @override
  PatchMovieRequest coverImageId(int? coverImageId) =>
      call(coverImageId: coverImageId);

  @override
  PatchMovieRequest genres(List<String>? genres) => call(genres: genres);

  @override
  PatchMovieRequest name(String? name) => call(name: name);

  @override
  PatchMovieRequest plot(String? plot) => call(plot: plot);

  @override
  PatchMovieRequest releaseDate(DateTime? releaseDate) =>
      call(releaseDate: releaseDate);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PatchMovieRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PatchMovieRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PatchMovieRequest call({
    Object? countryOfOrigin = const $CopyWithPlaceholder(),
    Object? coverImageId = const $CopyWithPlaceholder(),
    Object? genres = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? plot = const $CopyWithPlaceholder(),
    Object? releaseDate = const $CopyWithPlaceholder(),
  }) {
    return PatchMovieRequest(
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
      name: name == const $CopyWithPlaceholder()
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String?,
      plot: plot == const $CopyWithPlaceholder()
          ? _value.plot
          // ignore: cast_nullable_to_non_nullable
          : plot as String?,
      releaseDate: releaseDate == const $CopyWithPlaceholder()
          ? _value.releaseDate
          // ignore: cast_nullable_to_non_nullable
          : releaseDate as DateTime?,
    );
  }
}

extension $PatchMovieRequestCopyWith on PatchMovieRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPatchMovieRequest.copyWith(...)` or `instanceOfPatchMovieRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PatchMovieRequestCWProxy get copyWith =>
      _$PatchMovieRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PatchMovieRequest _$PatchMovieRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'PatchMovieRequest',
      json,
      ($checkedConvert) {
        final val = PatchMovieRequest(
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
          name: $checkedConvert('name', (v) => v as String?),
          plot: $checkedConvert('plot', (v) => v as String?),
          releaseDate: $checkedConvert(
            'release_date',
            (v) => v == null ? null : DateTime.parse(v as String),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'countryOfOrigin': 'country_of_origin',
        'coverImageId': 'cover_image_id',
        'releaseDate': 'release_date',
      },
    );

Map<String, dynamic> _$PatchMovieRequestToJson(PatchMovieRequest instance) =>
    <String, dynamic>{
      'country_of_origin': ?instance.countryOfOrigin,
      'cover_image_id': ?instance.coverImageId,
      'genres': ?instance.genres,
      'name': ?instance.name,
      'plot': ?instance.plot,
      'release_date': ?instance.releaseDate?.toIso8601String(),
    };
