// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gallery_list_links.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$GalleryListLinksCWProxy {
  GalleryListLinks next(Link? next);

  GalleryListLinks prev(Link? prev);

  GalleryListLinks search(Link search);

  GalleryListLinks self(Link self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `GalleryListLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GalleryListLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  GalleryListLinks call({Link? next, Link? prev, Link search, Link self});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfGalleryListLinks.copyWith(...)` or call `instanceOfGalleryListLinks.copyWith.fieldName(value)` for a single field.
class _$GalleryListLinksCWProxyImpl implements _$GalleryListLinksCWProxy {
  const _$GalleryListLinksCWProxyImpl(this._value);

  final GalleryListLinks _value;

  @override
  GalleryListLinks next(Link? next) => call(next: next);

  @override
  GalleryListLinks prev(Link? prev) => call(prev: prev);

  @override
  GalleryListLinks search(Link search) => call(search: search);

  @override
  GalleryListLinks self(Link self) => call(self: self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `GalleryListLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GalleryListLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  GalleryListLinks call({
    Object? next = const $CopyWithPlaceholder(),
    Object? prev = const $CopyWithPlaceholder(),
    Object? search = const $CopyWithPlaceholder(),
    Object? self = const $CopyWithPlaceholder(),
  }) {
    return GalleryListLinks(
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

extension $GalleryListLinksCopyWith on GalleryListLinks {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfGalleryListLinks.copyWith(...)` or `instanceOfGalleryListLinks.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$GalleryListLinksCWProxy get copyWith => _$GalleryListLinksCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GalleryListLinks _$GalleryListLinksFromJson(Map<String, dynamic> json) =>
    $checkedCreate('GalleryListLinks', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['search', 'self']);
      final val = GalleryListLinks(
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

Map<String, dynamic> _$GalleryListLinksToJson(GalleryListLinks instance) =>
    <String, dynamic>{
      'next': ?instance.next?.toJson(),
      'prev': ?instance.prev?.toJson(),
      'search': instance.search.toJson(),
      'self': instance.self.toJson(),
    };
