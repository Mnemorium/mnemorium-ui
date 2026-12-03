// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gallery_links.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$GalleryLinksCWProxy {
  GalleryLinks items(Link items);

  GalleryLinks self(Link self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `GalleryLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GalleryLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  GalleryLinks call({Link items, Link self});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfGalleryLinks.copyWith(...)` or call `instanceOfGalleryLinks.copyWith.fieldName(value)` for a single field.
class _$GalleryLinksCWProxyImpl implements _$GalleryLinksCWProxy {
  const _$GalleryLinksCWProxyImpl(this._value);

  final GalleryLinks _value;

  @override
  GalleryLinks items(Link items) => call(items: items);

  @override
  GalleryLinks self(Link self) => call(self: self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `GalleryLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GalleryLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  GalleryLinks call({
    Object? items = const $CopyWithPlaceholder(),
    Object? self = const $CopyWithPlaceholder(),
  }) {
    return GalleryLinks(
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as Link,
      self: self == const $CopyWithPlaceholder() || self == null
          ? _value.self
          // ignore: cast_nullable_to_non_nullable
          : self as Link,
    );
  }
}

extension $GalleryLinksCopyWith on GalleryLinks {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfGalleryLinks.copyWith(...)` or `instanceOfGalleryLinks.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$GalleryLinksCWProxy get copyWith => _$GalleryLinksCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GalleryLinks _$GalleryLinksFromJson(Map<String, dynamic> json) =>
    $checkedCreate('GalleryLinks', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items', 'self']);
      final val = GalleryLinks(
        items: $checkedConvert(
          'items',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
        self: $checkedConvert(
          'self',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$GalleryLinksToJson(GalleryLinks instance) =>
    <String, dynamic>{
      'items': instance.items.toJson(),
      'self': instance.self.toJson(),
    };
