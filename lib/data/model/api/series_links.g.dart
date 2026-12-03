// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'series_links.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SeriesLinksCWProxy {
  SeriesLinks cover(Link? cover);

  SeriesLinks self(Link self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SeriesLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SeriesLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  SeriesLinks call({Link? cover, Link self});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSeriesLinks.copyWith(...)` or call `instanceOfSeriesLinks.copyWith.fieldName(value)` for a single field.
class _$SeriesLinksCWProxyImpl implements _$SeriesLinksCWProxy {
  const _$SeriesLinksCWProxyImpl(this._value);

  final SeriesLinks _value;

  @override
  SeriesLinks cover(Link? cover) => call(cover: cover);

  @override
  SeriesLinks self(Link self) => call(self: self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SeriesLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SeriesLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SeriesLinks call({
    Object? cover = const $CopyWithPlaceholder(),
    Object? self = const $CopyWithPlaceholder(),
  }) {
    return SeriesLinks(
      cover: cover == const $CopyWithPlaceholder()
          ? _value.cover
          // ignore: cast_nullable_to_non_nullable
          : cover as Link?,
      self: self == const $CopyWithPlaceholder() || self == null
          ? _value.self
          // ignore: cast_nullable_to_non_nullable
          : self as Link,
    );
  }
}

extension $SeriesLinksCopyWith on SeriesLinks {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSeriesLinks.copyWith(...)` or `instanceOfSeriesLinks.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SeriesLinksCWProxy get copyWith => _$SeriesLinksCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SeriesLinks _$SeriesLinksFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SeriesLinks', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['self']);
      final val = SeriesLinks(
        cover: $checkedConvert(
          'cover',
          (v) => v == null ? null : Link.fromJson(v as Map<String, dynamic>),
        ),
        self: $checkedConvert(
          'self',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$SeriesLinksToJson(SeriesLinks instance) =>
    <String, dynamic>{
      'cover': ?instance.cover?.toJson(),
      'self': instance.self.toJson(),
    };
