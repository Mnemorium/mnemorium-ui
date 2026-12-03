// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'playlist_links.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PlaylistLinksCWProxy {
  PlaylistLinks cover(Link? cover);

  PlaylistLinks self(Link self);

  PlaylistLinks tracks(Link tracks);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PlaylistLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PlaylistLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  PlaylistLinks call({Link? cover, Link self, Link tracks});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPlaylistLinks.copyWith(...)` or call `instanceOfPlaylistLinks.copyWith.fieldName(value)` for a single field.
class _$PlaylistLinksCWProxyImpl implements _$PlaylistLinksCWProxy {
  const _$PlaylistLinksCWProxyImpl(this._value);

  final PlaylistLinks _value;

  @override
  PlaylistLinks cover(Link? cover) => call(cover: cover);

  @override
  PlaylistLinks self(Link self) => call(self: self);

  @override
  PlaylistLinks tracks(Link tracks) => call(tracks: tracks);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PlaylistLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PlaylistLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PlaylistLinks call({
    Object? cover = const $CopyWithPlaceholder(),
    Object? self = const $CopyWithPlaceholder(),
    Object? tracks = const $CopyWithPlaceholder(),
  }) {
    return PlaylistLinks(
      cover: cover == const $CopyWithPlaceholder()
          ? _value.cover
          // ignore: cast_nullable_to_non_nullable
          : cover as Link?,
      self: self == const $CopyWithPlaceholder() || self == null
          ? _value.self
          // ignore: cast_nullable_to_non_nullable
          : self as Link,
      tracks: tracks == const $CopyWithPlaceholder() || tracks == null
          ? _value.tracks
          // ignore: cast_nullable_to_non_nullable
          : tracks as Link,
    );
  }
}

extension $PlaylistLinksCopyWith on PlaylistLinks {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPlaylistLinks.copyWith(...)` or `instanceOfPlaylistLinks.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PlaylistLinksCWProxy get copyWith => _$PlaylistLinksCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlaylistLinks _$PlaylistLinksFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PlaylistLinks', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['self', 'tracks']);
      final val = PlaylistLinks(
        cover: $checkedConvert(
          'cover',
          (v) => v == null ? null : Link.fromJson(v as Map<String, dynamic>),
        ),
        self: $checkedConvert(
          'self',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
        tracks: $checkedConvert(
          'tracks',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$PlaylistLinksToJson(PlaylistLinks instance) =>
    <String, dynamic>{
      'cover': ?instance.cover?.toJson(),
      'self': instance.self.toJson(),
      'tracks': instance.tracks.toJson(),
    };
