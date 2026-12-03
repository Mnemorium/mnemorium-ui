// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'playlist_list_links.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PlaylistListLinksCWProxy {
  PlaylistListLinks next(Link? next);

  PlaylistListLinks prev(Link? prev);

  PlaylistListLinks search(Link search);

  PlaylistListLinks self(Link self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PlaylistListLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PlaylistListLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  PlaylistListLinks call({Link? next, Link? prev, Link search, Link self});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPlaylistListLinks.copyWith(...)` or call `instanceOfPlaylistListLinks.copyWith.fieldName(value)` for a single field.
class _$PlaylistListLinksCWProxyImpl implements _$PlaylistListLinksCWProxy {
  const _$PlaylistListLinksCWProxyImpl(this._value);

  final PlaylistListLinks _value;

  @override
  PlaylistListLinks next(Link? next) => call(next: next);

  @override
  PlaylistListLinks prev(Link? prev) => call(prev: prev);

  @override
  PlaylistListLinks search(Link search) => call(search: search);

  @override
  PlaylistListLinks self(Link self) => call(self: self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PlaylistListLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PlaylistListLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PlaylistListLinks call({
    Object? next = const $CopyWithPlaceholder(),
    Object? prev = const $CopyWithPlaceholder(),
    Object? search = const $CopyWithPlaceholder(),
    Object? self = const $CopyWithPlaceholder(),
  }) {
    return PlaylistListLinks(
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

extension $PlaylistListLinksCopyWith on PlaylistListLinks {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPlaylistListLinks.copyWith(...)` or `instanceOfPlaylistListLinks.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PlaylistListLinksCWProxy get copyWith =>
      _$PlaylistListLinksCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlaylistListLinks _$PlaylistListLinksFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PlaylistListLinks', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['search', 'self']);
      final val = PlaylistListLinks(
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

Map<String, dynamic> _$PlaylistListLinksToJson(PlaylistListLinks instance) =>
    <String, dynamic>{
      'next': ?instance.next?.toJson(),
      'prev': ?instance.prev?.toJson(),
      'search': instance.search.toJson(),
      'self': instance.self.toJson(),
    };
