// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_list_links.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MovieListLinksCWProxy {
  MovieListLinks next(Link? next);

  MovieListLinks prev(Link? prev);

  MovieListLinks search(Link search);

  MovieListLinks self(Link self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MovieListLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MovieListLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  MovieListLinks call({Link? next, Link? prev, Link search, Link self});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMovieListLinks.copyWith(...)` or call `instanceOfMovieListLinks.copyWith.fieldName(value)` for a single field.
class _$MovieListLinksCWProxyImpl implements _$MovieListLinksCWProxy {
  const _$MovieListLinksCWProxyImpl(this._value);

  final MovieListLinks _value;

  @override
  MovieListLinks next(Link? next) => call(next: next);

  @override
  MovieListLinks prev(Link? prev) => call(prev: prev);

  @override
  MovieListLinks search(Link search) => call(search: search);

  @override
  MovieListLinks self(Link self) => call(self: self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MovieListLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MovieListLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MovieListLinks call({
    Object? next = const $CopyWithPlaceholder(),
    Object? prev = const $CopyWithPlaceholder(),
    Object? search = const $CopyWithPlaceholder(),
    Object? self = const $CopyWithPlaceholder(),
  }) {
    return MovieListLinks(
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

extension $MovieListLinksCopyWith on MovieListLinks {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMovieListLinks.copyWith(...)` or `instanceOfMovieListLinks.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MovieListLinksCWProxy get copyWith => _$MovieListLinksCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MovieListLinks _$MovieListLinksFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MovieListLinks', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['search', 'self']);
      final val = MovieListLinks(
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

Map<String, dynamic> _$MovieListLinksToJson(MovieListLinks instance) =>
    <String, dynamic>{
      'next': ?instance.next?.toJson(),
      'prev': ?instance.prev?.toJson(),
      'search': instance.search.toJson(),
      'self': instance.self.toJson(),
    };
