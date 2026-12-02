// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'put_series_episode_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PutSeriesEpisodeRequestCWProxy {
  PutSeriesEpisodeRequest airDate(DateTime? airDate);

  PutSeriesEpisodeRequest name(String name);

  PutSeriesEpisodeRequest plot(String? plot);

  PutSeriesEpisodeRequest videoId(int videoId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PutSeriesEpisodeRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PutSeriesEpisodeRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  PutSeriesEpisodeRequest call({
    DateTime? airDate,
    String name,
    String? plot,
    int videoId,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPutSeriesEpisodeRequest.copyWith(...)` or call `instanceOfPutSeriesEpisodeRequest.copyWith.fieldName(value)` for a single field.
class _$PutSeriesEpisodeRequestCWProxyImpl
    implements _$PutSeriesEpisodeRequestCWProxy {
  const _$PutSeriesEpisodeRequestCWProxyImpl(this._value);

  final PutSeriesEpisodeRequest _value;

  @override
  PutSeriesEpisodeRequest airDate(DateTime? airDate) => call(airDate: airDate);

  @override
  PutSeriesEpisodeRequest name(String name) => call(name: name);

  @override
  PutSeriesEpisodeRequest plot(String? plot) => call(plot: plot);

  @override
  PutSeriesEpisodeRequest videoId(int videoId) => call(videoId: videoId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PutSeriesEpisodeRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PutSeriesEpisodeRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PutSeriesEpisodeRequest call({
    Object? airDate = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? plot = const $CopyWithPlaceholder(),
    Object? videoId = const $CopyWithPlaceholder(),
  }) {
    return PutSeriesEpisodeRequest(
      airDate: airDate == const $CopyWithPlaceholder()
          ? _value.airDate
          // ignore: cast_nullable_to_non_nullable
          : airDate as DateTime?,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      plot: plot == const $CopyWithPlaceholder()
          ? _value.plot
          // ignore: cast_nullable_to_non_nullable
          : plot as String?,
      videoId: videoId == const $CopyWithPlaceholder() || videoId == null
          ? _value.videoId
          // ignore: cast_nullable_to_non_nullable
          : videoId as int,
    );
  }
}

extension $PutSeriesEpisodeRequestCopyWith on PutSeriesEpisodeRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPutSeriesEpisodeRequest.copyWith(...)` or `instanceOfPutSeriesEpisodeRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PutSeriesEpisodeRequestCWProxy get copyWith =>
      _$PutSeriesEpisodeRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PutSeriesEpisodeRequest _$PutSeriesEpisodeRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PutSeriesEpisodeRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['name', 'video_id']);
  final val = PutSeriesEpisodeRequest(
    airDate: $checkedConvert(
      'air_date',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    name: $checkedConvert('name', (v) => v as String),
    plot: $checkedConvert('plot', (v) => v as String?),
    videoId: $checkedConvert('video_id', (v) => (v as num).toInt()),
  );
  return val;
}, fieldKeyMap: const {'airDate': 'air_date', 'videoId': 'video_id'});

Map<String, dynamic> _$PutSeriesEpisodeRequestToJson(
  PutSeriesEpisodeRequest instance,
) => <String, dynamic>{
  'air_date': ?instance.airDate?.toIso8601String(),
  'name': instance.name,
  'plot': ?instance.plot,
  'video_id': instance.videoId,
};
