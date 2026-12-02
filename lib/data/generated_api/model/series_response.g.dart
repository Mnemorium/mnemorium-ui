// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'series_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SeriesResponseCWProxy {
  SeriesResponse links(SeriesLinks links);

  SeriesResponse countryOfOrigin(String? countryOfOrigin);

  SeriesResponse coverImageId(int? coverImageId);

  SeriesResponse firstAirDate(DateTime? firstAirDate);

  SeriesResponse genres(List<String> genres);

  SeriesResponse id(int id);

  SeriesResponse name(String name);

  SeriesResponse plot(String plot);

  SeriesResponse seasons(List<SeasonResponse> seasons);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SeriesResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SeriesResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  SeriesResponse call({
    SeriesLinks links,
    String? countryOfOrigin,
    int? coverImageId,
    DateTime? firstAirDate,
    List<String> genres,
    int id,
    String name,
    String plot,
    List<SeasonResponse> seasons,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSeriesResponse.copyWith(...)` or call `instanceOfSeriesResponse.copyWith.fieldName(value)` for a single field.
class _$SeriesResponseCWProxyImpl implements _$SeriesResponseCWProxy {
  const _$SeriesResponseCWProxyImpl(this._value);

  final SeriesResponse _value;

  @override
  SeriesResponse links(SeriesLinks links) => call(links: links);

  @override
  SeriesResponse countryOfOrigin(String? countryOfOrigin) =>
      call(countryOfOrigin: countryOfOrigin);

  @override
  SeriesResponse coverImageId(int? coverImageId) =>
      call(coverImageId: coverImageId);

  @override
  SeriesResponse firstAirDate(DateTime? firstAirDate) =>
      call(firstAirDate: firstAirDate);

  @override
  SeriesResponse genres(List<String> genres) => call(genres: genres);

  @override
  SeriesResponse id(int id) => call(id: id);

  @override
  SeriesResponse name(String name) => call(name: name);

  @override
  SeriesResponse plot(String plot) => call(plot: plot);

  @override
  SeriesResponse seasons(List<SeasonResponse> seasons) =>
      call(seasons: seasons);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SeriesResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SeriesResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SeriesResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? countryOfOrigin = const $CopyWithPlaceholder(),
    Object? coverImageId = const $CopyWithPlaceholder(),
    Object? firstAirDate = const $CopyWithPlaceholder(),
    Object? genres = const $CopyWithPlaceholder(),
    Object? id = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? plot = const $CopyWithPlaceholder(),
    Object? seasons = const $CopyWithPlaceholder(),
  }) {
    return SeriesResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as SeriesLinks,
      countryOfOrigin: countryOfOrigin == const $CopyWithPlaceholder()
          ? _value.countryOfOrigin
          // ignore: cast_nullable_to_non_nullable
          : countryOfOrigin as String?,
      coverImageId: coverImageId == const $CopyWithPlaceholder()
          ? _value.coverImageId
          // ignore: cast_nullable_to_non_nullable
          : coverImageId as int?,
      firstAirDate: firstAirDate == const $CopyWithPlaceholder()
          ? _value.firstAirDate
          // ignore: cast_nullable_to_non_nullable
          : firstAirDate as DateTime?,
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
      seasons: seasons == const $CopyWithPlaceholder() || seasons == null
          ? _value.seasons
          // ignore: cast_nullable_to_non_nullable
          : seasons as List<SeasonResponse>,
    );
  }
}

extension $SeriesResponseCopyWith on SeriesResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSeriesResponse.copyWith(...)` or `instanceOfSeriesResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SeriesResponseCWProxy get copyWith => _$SeriesResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SeriesResponse _$SeriesResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'SeriesResponse',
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
            'seasons',
          ],
        );
        final val = SeriesResponse(
          links: $checkedConvert(
            '_links',
            (v) => SeriesLinks.fromJson(v as Map<String, dynamic>),
          ),
          countryOfOrigin: $checkedConvert(
            'country_of_origin',
            (v) => v as String?,
          ),
          coverImageId: $checkedConvert(
            'cover_image_id',
            (v) => (v as num?)?.toInt(),
          ),
          firstAirDate: $checkedConvert(
            'first_air_date',
            (v) => v == null ? null : DateTime.parse(v as String),
          ),
          genres: $checkedConvert(
            'genres',
            (v) => (v as List<dynamic>).map((e) => e as String).toList(),
          ),
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          name: $checkedConvert('name', (v) => v as String),
          plot: $checkedConvert('plot', (v) => v as String),
          seasons: $checkedConvert(
            'seasons',
            (v) => (v as List<dynamic>)
                .map((e) => SeasonResponse.fromJson(e as Map<String, dynamic>))
                .toList(),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'links': '_links',
        'countryOfOrigin': 'country_of_origin',
        'coverImageId': 'cover_image_id',
        'firstAirDate': 'first_air_date',
      },
    );

Map<String, dynamic> _$SeriesResponseToJson(SeriesResponse instance) =>
    <String, dynamic>{
      '_links': instance.links.toJson(),
      'country_of_origin': ?instance.countryOfOrigin,
      'cover_image_id': ?instance.coverImageId,
      'first_air_date': ?instance.firstAirDate?.toIso8601String(),
      'genres': instance.genres,
      'id': instance.id,
      'name': instance.name,
      'plot': instance.plot,
      'seasons': instance.seasons.map((e) => e.toJson()).toList(),
    };
