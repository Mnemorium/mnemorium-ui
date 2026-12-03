// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'series_list_links.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SeriesListLinksCWProxy {
  SeriesListLinks next(Link? next);

  SeriesListLinks prev(Link? prev);

  SeriesListLinks search(Link search);

  SeriesListLinks self(Link self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SeriesListLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SeriesListLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  SeriesListLinks call({Link? next, Link? prev, Link search, Link self});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSeriesListLinks.copyWith(...)` or call `instanceOfSeriesListLinks.copyWith.fieldName(value)` for a single field.
class _$SeriesListLinksCWProxyImpl implements _$SeriesListLinksCWProxy {
  const _$SeriesListLinksCWProxyImpl(this._value);

  final SeriesListLinks _value;

  @override
  SeriesListLinks next(Link? next) => call(next: next);

  @override
  SeriesListLinks prev(Link? prev) => call(prev: prev);

  @override
  SeriesListLinks search(Link search) => call(search: search);

  @override
  SeriesListLinks self(Link self) => call(self: self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SeriesListLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SeriesListLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SeriesListLinks call({
    Object? next = const $CopyWithPlaceholder(),
    Object? prev = const $CopyWithPlaceholder(),
    Object? search = const $CopyWithPlaceholder(),
    Object? self = const $CopyWithPlaceholder(),
  }) {
    return SeriesListLinks(
      next: next == const $CopyWithPlaceholder()
          ? _value.next
          // ignore: cast_nullable_to_non_nullable
          : next as Link?,
      prev: prev == const $CopyWithPlaceholder()
          ? _value.prev
          // ignore: cast_nullable_to_non_nullable
          : prev as Link?,
      search: search == const $CopyWithPlaceholder() || search == null
          ? _value.search
          // ignore: cast_nullable_to_non_nullable
          : search as Link,
      self: self == const $CopyWithPlaceholder() || self == null
          ? _value.self
          // ignore: cast_nullable_to_non_nullable
          : self as Link,
    );
  }
}

extension $SeriesListLinksCopyWith on SeriesListLinks {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSeriesListLinks.copyWith(...)` or `instanceOfSeriesListLinks.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SeriesListLinksCWProxy get copyWith => _$SeriesListLinksCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SeriesListLinks _$SeriesListLinksFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SeriesListLinks', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['search', 'self']);
      final val = SeriesListLinks(
        next: $checkedConvert(
          'next',
          (v) => v == null ? null : Link.fromJson(v as Map<String, dynamic>),
        ),
        prev: $checkedConvert(
          'prev',
          (v) => v == null ? null : Link.fromJson(v as Map<String, dynamic>),
        ),
        search: $checkedConvert(
          'search',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
        self: $checkedConvert(
          'self',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$SeriesListLinksToJson(SeriesListLinks instance) =>
    <String, dynamic>{
      'next': ?instance.next?.toJson(),
      'prev': ?instance.prev?.toJson(),
      'search': instance.search.toJson(),
      'self': instance.self.toJson(),
    };
