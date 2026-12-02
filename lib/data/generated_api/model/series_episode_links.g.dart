// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'series_episode_links.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SeriesEpisodeLinksCWProxy {
  SeriesEpisodeLinks season(Link season);

  SeriesEpisodeLinks self(Link self);

  SeriesEpisodeLinks series(Link series);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SeriesEpisodeLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SeriesEpisodeLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  SeriesEpisodeLinks call({Link season, Link self, Link series});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSeriesEpisodeLinks.copyWith(...)` or call `instanceOfSeriesEpisodeLinks.copyWith.fieldName(value)` for a single field.
class _$SeriesEpisodeLinksCWProxyImpl implements _$SeriesEpisodeLinksCWProxy {
  const _$SeriesEpisodeLinksCWProxyImpl(this._value);

  final SeriesEpisodeLinks _value;

  @override
  SeriesEpisodeLinks season(Link season) => call(season: season);

  @override
  SeriesEpisodeLinks self(Link self) => call(self: self);

  @override
  SeriesEpisodeLinks series(Link series) => call(series: series);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SeriesEpisodeLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SeriesEpisodeLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SeriesEpisodeLinks call({
    Object? season = const $CopyWithPlaceholder(),
    Object? self = const $CopyWithPlaceholder(),
    Object? series = const $CopyWithPlaceholder(),
  }) {
    return SeriesEpisodeLinks(
      season: season == const $CopyWithPlaceholder() || season == null
          ? _value.season
          // ignore: cast_nullable_to_non_nullable
          : season as Link,
      self: self == const $CopyWithPlaceholder() || self == null
          ? _value.self
          // ignore: cast_nullable_to_non_nullable
          : self as Link,
      series: series == const $CopyWithPlaceholder() || series == null
          ? _value.series
          // ignore: cast_nullable_to_non_nullable
          : series as Link,
    );
  }
}

extension $SeriesEpisodeLinksCopyWith on SeriesEpisodeLinks {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSeriesEpisodeLinks.copyWith(...)` or `instanceOfSeriesEpisodeLinks.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SeriesEpisodeLinksCWProxy get copyWith =>
      _$SeriesEpisodeLinksCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SeriesEpisodeLinks _$SeriesEpisodeLinksFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SeriesEpisodeLinks', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['season', 'self', 'series']);
      final val = SeriesEpisodeLinks(
        season: $checkedConvert(
          'season',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
        self: $checkedConvert(
          'self',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
        series: $checkedConvert(
          'series',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$SeriesEpisodeLinksToJson(SeriesEpisodeLinks instance) =>
    <String, dynamic>{
      'season': instance.season.toJson(),
      'self': instance.self.toJson(),
      'series': instance.series.toJson(),
    };
