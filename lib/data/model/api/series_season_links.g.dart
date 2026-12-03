// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'series_season_links.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SeriesSeasonLinksCWProxy {
  SeriesSeasonLinks cover(Link? cover);

  SeriesSeasonLinks episodes(Link episodes);

  SeriesSeasonLinks self(Link self);

  SeriesSeasonLinks series(Link series);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SeriesSeasonLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SeriesSeasonLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  SeriesSeasonLinks call({Link? cover, Link episodes, Link self, Link series});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSeriesSeasonLinks.copyWith(...)` or call `instanceOfSeriesSeasonLinks.copyWith.fieldName(value)` for a single field.
class _$SeriesSeasonLinksCWProxyImpl implements _$SeriesSeasonLinksCWProxy {
  const _$SeriesSeasonLinksCWProxyImpl(this._value);

  final SeriesSeasonLinks _value;

  @override
  SeriesSeasonLinks cover(Link? cover) => call(cover: cover);

  @override
  SeriesSeasonLinks episodes(Link episodes) => call(episodes: episodes);

  @override
  SeriesSeasonLinks self(Link self) => call(self: self);

  @override
  SeriesSeasonLinks series(Link series) => call(series: series);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SeriesSeasonLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SeriesSeasonLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SeriesSeasonLinks call({
    Object? cover = const $CopyWithPlaceholder(),
    Object? episodes = const $CopyWithPlaceholder(),
    Object? self = const $CopyWithPlaceholder(),
    Object? series = const $CopyWithPlaceholder(),
  }) {
    return SeriesSeasonLinks(
      cover: cover == const $CopyWithPlaceholder()
          ? _value.cover
          // ignore: cast_nullable_to_non_nullable
          : cover as Link?,
      episodes: episodes == const $CopyWithPlaceholder() || episodes == null
          ? _value.episodes
          // ignore: cast_nullable_to_non_nullable
          : episodes as Link,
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

extension $SeriesSeasonLinksCopyWith on SeriesSeasonLinks {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSeriesSeasonLinks.copyWith(...)` or `instanceOfSeriesSeasonLinks.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SeriesSeasonLinksCWProxy get copyWith =>
      _$SeriesSeasonLinksCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SeriesSeasonLinks _$SeriesSeasonLinksFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SeriesSeasonLinks', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['episodes', 'self', 'series']);
      final val = SeriesSeasonLinks(
        cover: $checkedConvert(
          'cover',
          (v) => v == null ? null : Link.fromJson(v as Map<String, dynamic>),
        ),
        episodes: $checkedConvert(
          'episodes',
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

Map<String, dynamic> _$SeriesSeasonLinksToJson(SeriesSeasonLinks instance) =>
    <String, dynamic>{
      'cover': ?instance.cover?.toJson(),
      'episodes': instance.episodes.toJson(),
      'self': instance.self.toJson(),
      'series': instance.series.toJson(),
    };
