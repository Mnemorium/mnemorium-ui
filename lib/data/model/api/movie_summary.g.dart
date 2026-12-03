// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_summary.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MovieSummaryCWProxy {
  MovieSummary links(MovieLinks links);

  MovieSummary coverImageId(int? coverImageId);

  MovieSummary id(int id);

  MovieSummary name(String name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MovieSummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MovieSummary(...).copyWith(id: 12, name: "My name")
  /// ```
  MovieSummary call({MovieLinks links, int? coverImageId, int id, String name});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMovieSummary.copyWith(...)` or call `instanceOfMovieSummary.copyWith.fieldName(value)` for a single field.
class _$MovieSummaryCWProxyImpl implements _$MovieSummaryCWProxy {
  const _$MovieSummaryCWProxyImpl(this._value);

  final MovieSummary _value;

  @override
  MovieSummary links(MovieLinks links) => call(links: links);

  @override
  MovieSummary coverImageId(int? coverImageId) =>
      call(coverImageId: coverImageId);

  @override
  MovieSummary id(int id) => call(id: id);

  @override
  MovieSummary name(String name) => call(name: name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MovieSummary(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MovieSummary(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MovieSummary call({
    Object? links = const $CopyWithPlaceholder(),
    Object? coverImageId = const $CopyWithPlaceholder(),
    Object? id = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
  }) {
    return MovieSummary(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as MovieLinks,
      coverImageId: coverImageId == const $CopyWithPlaceholder()
          ? _value.coverImageId
          // ignore: cast_nullable_to_non_nullable
          : coverImageId as int?,
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
    );
  }
}

extension $MovieSummaryCopyWith on MovieSummary {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMovieSummary.copyWith(...)` or `instanceOfMovieSummary.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MovieSummaryCWProxy get copyWith => _$MovieSummaryCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MovieSummary _$MovieSummaryFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'MovieSummary',
      json,
      ($checkedConvert) {
        $checkKeys(json, requiredKeys: const ['_links', 'id', 'name']);
        final val = MovieSummary(
          links: $checkedConvert(
            '_links',
            (v) => MovieLinks.fromJson(v as Map<String, dynamic>),
          ),
          coverImageId: $checkedConvert(
            'cover_image_id',
            (v) => (v as num?)?.toInt(),
          ),
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          name: $checkedConvert('name', (v) => v as String),
        );
        return val;
      },
      fieldKeyMap: const {'links': '_links', 'coverImageId': 'cover_image_id'},
    );

Map<String, dynamic> _$MovieSummaryToJson(MovieSummary instance) =>
    <String, dynamic>{
      '_links': instance.links.toJson(),
      'cover_image_id': ?instance.coverImageId,
      'id': instance.id,
      'name': instance.name,
    };
