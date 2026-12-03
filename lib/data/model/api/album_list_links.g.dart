// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'album_list_links.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AlbumListLinksCWProxy {
  AlbumListLinks next(Link? next);

  AlbumListLinks prev(Link? prev);

  AlbumListLinks search(Link search);

  AlbumListLinks self(Link self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AlbumListLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AlbumListLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  AlbumListLinks call({Link? next, Link? prev, Link search, Link self});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAlbumListLinks.copyWith(...)` or call `instanceOfAlbumListLinks.copyWith.fieldName(value)` for a single field.
class _$AlbumListLinksCWProxyImpl implements _$AlbumListLinksCWProxy {
  const _$AlbumListLinksCWProxyImpl(this._value);

  final AlbumListLinks _value;

  @override
  AlbumListLinks next(Link? next) => call(next: next);

  @override
  AlbumListLinks prev(Link? prev) => call(prev: prev);

  @override
  AlbumListLinks search(Link search) => call(search: search);

  @override
  AlbumListLinks self(Link self) => call(self: self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AlbumListLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AlbumListLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AlbumListLinks call({
    Object? next = const $CopyWithPlaceholder(),
    Object? prev = const $CopyWithPlaceholder(),
    Object? search = const $CopyWithPlaceholder(),
    Object? self = const $CopyWithPlaceholder(),
  }) {
    return AlbumListLinks(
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

extension $AlbumListLinksCopyWith on AlbumListLinks {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAlbumListLinks.copyWith(...)` or `instanceOfAlbumListLinks.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AlbumListLinksCWProxy get copyWith => _$AlbumListLinksCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AlbumListLinks _$AlbumListLinksFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AlbumListLinks', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['search', 'self']);
      final val = AlbumListLinks(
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

Map<String, dynamic> _$AlbumListLinksToJson(AlbumListLinks instance) =>
    <String, dynamic>{
      'next': ?instance.next?.toJson(),
      'prev': ?instance.prev?.toJson(),
      'search': instance.search.toJson(),
      'self': instance.self.toJson(),
    };
