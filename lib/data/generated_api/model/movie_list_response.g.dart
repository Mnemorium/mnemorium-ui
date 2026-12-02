// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_list_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MovieListResponseCWProxy {
  MovieListResponse embedded(MovieEmbedded embedded);

  MovieListResponse links(MovieListLinks links);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MovieListResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MovieListResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  MovieListResponse call({MovieEmbedded embedded, MovieListLinks links});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMovieListResponse.copyWith(...)` or call `instanceOfMovieListResponse.copyWith.fieldName(value)` for a single field.
class _$MovieListResponseCWProxyImpl implements _$MovieListResponseCWProxy {
  const _$MovieListResponseCWProxyImpl(this._value);

  final MovieListResponse _value;

  @override
  MovieListResponse embedded(MovieEmbedded embedded) =>
      call(embedded: embedded);

  @override
  MovieListResponse links(MovieListLinks links) => call(links: links);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MovieListResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MovieListResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MovieListResponse call({
    Object? embedded = const $CopyWithPlaceholder(),
    Object? links = const $CopyWithPlaceholder(),
  }) {
    return MovieListResponse(
      embedded: embedded == const $CopyWithPlaceholder() || embedded == null
          ? _value.embedded
          // ignore: cast_nullable_to_non_nullable
          : embedded as MovieEmbedded,
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as MovieListLinks,
    );
  }
}

extension $MovieListResponseCopyWith on MovieListResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMovieListResponse.copyWith(...)` or `instanceOfMovieListResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MovieListResponseCWProxy get copyWith =>
      _$MovieListResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MovieListResponse _$MovieListResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MovieListResponse', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['_embedded', '_links']);
      final val = MovieListResponse(
        embedded: $checkedConvert(
          '_embedded',
          (v) => MovieEmbedded.fromJson(v as Map<String, dynamic>),
        ),
        links: $checkedConvert(
          '_links',
          (v) => MovieListLinks.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    }, fieldKeyMap: const {'embedded': '_embedded', 'links': '_links'});

Map<String, dynamic> _$MovieListResponseToJson(MovieListResponse instance) =>
    <String, dynamic>{
      '_embedded': instance.embedded.toJson(),
      '_links': instance.links.toJson(),
    };
