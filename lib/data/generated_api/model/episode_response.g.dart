// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'episode_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$EpisodeResponseCWProxy {
  EpisodeResponse links(SeriesEpisodeLinks links);

  EpisodeResponse airDate(DateTime? airDate);

  EpisodeResponse id(int id);

  EpisodeResponse name(String name);

  EpisodeResponse plot(String plot);

  EpisodeResponse seasonIndex(int seasonIndex);

  EpisodeResponse seriesId(int seriesId);

  EpisodeResponse video(VideoResponse video);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `EpisodeResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// EpisodeResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  EpisodeResponse call({
    SeriesEpisodeLinks links,
    DateTime? airDate,
    int id,
    String name,
    String plot,
    int seasonIndex,
    int seriesId,
    VideoResponse video,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfEpisodeResponse.copyWith(...)` or call `instanceOfEpisodeResponse.copyWith.fieldName(value)` for a single field.
class _$EpisodeResponseCWProxyImpl implements _$EpisodeResponseCWProxy {
  const _$EpisodeResponseCWProxyImpl(this._value);

  final EpisodeResponse _value;

  @override
  EpisodeResponse links(SeriesEpisodeLinks links) => call(links: links);

  @override
  EpisodeResponse airDate(DateTime? airDate) => call(airDate: airDate);

  @override
  EpisodeResponse id(int id) => call(id: id);

  @override
  EpisodeResponse name(String name) => call(name: name);

  @override
  EpisodeResponse plot(String plot) => call(plot: plot);

  @override
  EpisodeResponse seasonIndex(int seasonIndex) =>
      call(seasonIndex: seasonIndex);

  @override
  EpisodeResponse seriesId(int seriesId) => call(seriesId: seriesId);

  @override
  EpisodeResponse video(VideoResponse video) => call(video: video);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `EpisodeResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// EpisodeResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  EpisodeResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? airDate = const $CopyWithPlaceholder(),
    Object? id = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? plot = const $CopyWithPlaceholder(),
    Object? seasonIndex = const $CopyWithPlaceholder(),
    Object? seriesId = const $CopyWithPlaceholder(),
    Object? video = const $CopyWithPlaceholder(),
  }) {
    return EpisodeResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as SeriesEpisodeLinks,
      airDate: airDate == const $CopyWithPlaceholder()
          ? _value.airDate
          // ignore: cast_nullable_to_non_nullable
          : airDate as DateTime?,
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
      seasonIndex:
          seasonIndex == const $CopyWithPlaceholder() || seasonIndex == null
          ? _value.seasonIndex
          // ignore: cast_nullable_to_non_nullable
          : seasonIndex as int,
      seriesId: seriesId == const $CopyWithPlaceholder() || seriesId == null
          ? _value.seriesId
          // ignore: cast_nullable_to_non_nullable
          : seriesId as int,
      video: video == const $CopyWithPlaceholder() || video == null
          ? _value.video
          // ignore: cast_nullable_to_non_nullable
          : video as VideoResponse,
    );
  }
}

extension $EpisodeResponseCopyWith on EpisodeResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfEpisodeResponse.copyWith(...)` or `instanceOfEpisodeResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$EpisodeResponseCWProxy get copyWith => _$EpisodeResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EpisodeResponse _$EpisodeResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'EpisodeResponse',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            '_links',
            'id',
            'name',
            'plot',
            'season_index',
            'series_id',
            'video',
          ],
        );
        final val = EpisodeResponse(
          links: $checkedConvert(
            '_links',
            (v) => SeriesEpisodeLinks.fromJson(v as Map<String, dynamic>),
          ),
          airDate: $checkedConvert(
            'air_date',
            (v) => v == null ? null : DateTime.parse(v as String),
          ),
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          name: $checkedConvert('name', (v) => v as String),
          plot: $checkedConvert('plot', (v) => v as String),
          seasonIndex: $checkedConvert(
            'season_index',
            (v) => (v as num).toInt(),
          ),
          seriesId: $checkedConvert('series_id', (v) => (v as num).toInt()),
          video: $checkedConvert(
            'video',
            (v) => VideoResponse.fromJson(v as Map<String, dynamic>),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'links': '_links',
        'airDate': 'air_date',
        'seasonIndex': 'season_index',
        'seriesId': 'series_id',
      },
    );

Map<String, dynamic> _$EpisodeResponseToJson(EpisodeResponse instance) =>
    <String, dynamic>{
      '_links': instance.links.toJson(),
      'air_date': ?instance.airDate?.toIso8601String(),
      'id': instance.id,
      'name': instance.name,
      'plot': instance.plot,
      'season_index': instance.seasonIndex,
      'series_id': instance.seriesId,
      'video': instance.video.toJson(),
    };
