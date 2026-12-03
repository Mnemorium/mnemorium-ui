// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'album_links.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AlbumLinksCWProxy {
  AlbumLinks cover(Link? cover);

  AlbumLinks group(Link group);

  AlbumLinks self(Link self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AlbumLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AlbumLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  AlbumLinks call({Link? cover, Link group, Link self});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAlbumLinks.copyWith(...)` or call `instanceOfAlbumLinks.copyWith.fieldName(value)` for a single field.
class _$AlbumLinksCWProxyImpl implements _$AlbumLinksCWProxy {
  const _$AlbumLinksCWProxyImpl(this._value);

  final AlbumLinks _value;

  @override
  AlbumLinks cover(Link? cover) => call(cover: cover);

  @override
  AlbumLinks group(Link group) => call(group: group);

  @override
  AlbumLinks self(Link self) => call(self: self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AlbumLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AlbumLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AlbumLinks call({
    Object? cover = const $CopyWithPlaceholder(),
    Object? group = const $CopyWithPlaceholder(),
    Object? self = const $CopyWithPlaceholder(),
  }) {
    return AlbumLinks(
      cover: cover == const $CopyWithPlaceholder()
          ? _value.cover
          // ignore: cast_nullable_to_non_nullable
          : cover as Link?,
      group: group == const $CopyWithPlaceholder() || group == null
          ? _value.group
          // ignore: cast_nullable_to_non_nullable
          : group as Link,
      self: self == const $CopyWithPlaceholder() || self == null
          ? _value.self
          // ignore: cast_nullable_to_non_nullable
          : self as Link,
    );
  }
}

extension $AlbumLinksCopyWith on AlbumLinks {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAlbumLinks.copyWith(...)` or `instanceOfAlbumLinks.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AlbumLinksCWProxy get copyWith => _$AlbumLinksCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AlbumLinks _$AlbumLinksFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AlbumLinks', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['group', 'self']);
      final val = AlbumLinks(
        cover: $checkedConvert(
          'cover',
          (v) => v == null ? null : Link.fromJson(v as Map<String, dynamic>),
        ),
        group: $checkedConvert(
          'group',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
        self: $checkedConvert(
          'self',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AlbumLinksToJson(AlbumLinks instance) =>
    <String, dynamic>{
      'cover': ?instance.cover?.toJson(),
      'group': instance.group.toJson(),
      'self': instance.self.toJson(),
    };
