// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_links.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MovieLinksCWProxy {
  MovieLinks cover(Link? cover);

  MovieLinks self(Link self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MovieLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MovieLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  MovieLinks call({Link? cover, Link self});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMovieLinks.copyWith(...)` or call `instanceOfMovieLinks.copyWith.fieldName(value)` for a single field.
class _$MovieLinksCWProxyImpl implements _$MovieLinksCWProxy {
  const _$MovieLinksCWProxyImpl(this._value);

  final MovieLinks _value;

  @override
  MovieLinks cover(Link? cover) => call(cover: cover);

  @override
  MovieLinks self(Link self) => call(self: self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MovieLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MovieLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MovieLinks call({
    Object? cover = const $CopyWithPlaceholder(),
    Object? self = const $CopyWithPlaceholder(),
  }) {
    return MovieLinks(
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

extension $MovieLinksCopyWith on MovieLinks {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMovieLinks.copyWith(...)` or `instanceOfMovieLinks.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MovieLinksCWProxy get copyWith => _$MovieLinksCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MovieLinks _$MovieLinksFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MovieLinks', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['self']);
      final val = MovieLinks(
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

Map<String, dynamic> _$MovieLinksToJson(MovieLinks instance) =>
    <String, dynamic>{
      'cover': ?instance.cover?.toJson(),
      'self': instance.self.toJson(),
    };
