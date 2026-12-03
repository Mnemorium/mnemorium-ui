// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'season_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SeasonResponseCWProxy {
  SeasonResponse links(SeriesSeasonLinks links);

  SeasonResponse coverImageId(int? coverImageId);

  SeasonResponse episodeCount(int episodeCount);

  SeasonResponse index(int index);

  SeasonResponse name(String? name);

  SeasonResponse seriesId(int seriesId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SeasonResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SeasonResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  SeasonResponse call({
    SeriesSeasonLinks links,
    int? coverImageId,
    int episodeCount,
    int index,
    String? name,
    int seriesId,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSeasonResponse.copyWith(...)` or call `instanceOfSeasonResponse.copyWith.fieldName(value)` for a single field.
class _$SeasonResponseCWProxyImpl implements _$SeasonResponseCWProxy {
  const _$SeasonResponseCWProxyImpl(this._value);

  final SeasonResponse _value;

  @override
  SeasonResponse links(SeriesSeasonLinks links) => call(links: links);

  @override
  SeasonResponse coverImageId(int? coverImageId) =>
      call(coverImageId: coverImageId);

  @override
  SeasonResponse episodeCount(int episodeCount) =>
      call(episodeCount: episodeCount);

  @override
  SeasonResponse index(int index) => call(index: index);

  @override
  SeasonResponse name(String? name) => call(name: name);

  @override
  SeasonResponse seriesId(int seriesId) => call(seriesId: seriesId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SeasonResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SeasonResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SeasonResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? coverImageId = const $CopyWithPlaceholder(),
    Object? episodeCount = const $CopyWithPlaceholder(),
    Object? index = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? seriesId = const $CopyWithPlaceholder(),
  }) {
    return SeasonResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as SeriesSeasonLinks,
      coverImageId: coverImageId == const $CopyWithPlaceholder()
          ? _value.coverImageId
          // ignore: cast_nullable_to_non_nullable
          : coverImageId as int?,
      episodeCount:
          episodeCount == const $CopyWithPlaceholder() || episodeCount == null
          ? _value.episodeCount
          // ignore: cast_nullable_to_non_nullable
          : episodeCount as int,
      index: index == const $CopyWithPlaceholder() || index == null
          ? _value.index
          // ignore: cast_nullable_to_non_nullable
          : index as int,
      name: name == const $CopyWithPlaceholder()
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String?,
      seriesId: seriesId == const $CopyWithPlaceholder() || seriesId == null
          ? _value.seriesId
          // ignore: cast_nullable_to_non_nullable
          : seriesId as int,
    );
  }
}

extension $SeasonResponseCopyWith on SeasonResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSeasonResponse.copyWith(...)` or `instanceOfSeasonResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SeasonResponseCWProxy get copyWith => _$SeasonResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SeasonResponse _$SeasonResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'SeasonResponse',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const ['_links', 'episode_count', 'index', 'series_id'],
        );
        final val = SeasonResponse(
          links: $checkedConvert(
            '_links',
            (v) => SeriesSeasonLinks.fromJson(v as Map<String, dynamic>),
          ),
          coverImageId: $checkedConvert(
            'cover_image_id',
            (v) => (v as num?)?.toInt(),
          ),
          episodeCount: $checkedConvert(
            'episode_count',
            (v) => (v as num).toInt(),
          ),
          index: $checkedConvert('index', (v) => (v as num).toInt()),
          name: $checkedConvert('name', (v) => v as String?),
          seriesId: $checkedConvert('series_id', (v) => (v as num).toInt()),
        );
        return val;
      },
      fieldKeyMap: const {
        'links': '_links',
        'coverImageId': 'cover_image_id',
        'episodeCount': 'episode_count',
        'seriesId': 'series_id',
      },
    );

Map<String, dynamic> _$SeasonResponseToJson(SeasonResponse instance) =>
    <String, dynamic>{
      '_links': instance.links.toJson(),
      'cover_image_id': ?instance.coverImageId,
      'episode_count': instance.episodeCount,
      'index': instance.index,
      'name': ?instance.name,
      'series_id': instance.seriesId,
    };
