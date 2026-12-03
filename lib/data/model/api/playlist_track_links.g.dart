// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'playlist_track_links.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PlaylistTrackLinksCWProxy {
  PlaylistTrackLinks playlist(Link playlist);

  PlaylistTrackLinks self(Link self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PlaylistTrackLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PlaylistTrackLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  PlaylistTrackLinks call({Link playlist, Link self});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPlaylistTrackLinks.copyWith(...)` or call `instanceOfPlaylistTrackLinks.copyWith.fieldName(value)` for a single field.
class _$PlaylistTrackLinksCWProxyImpl implements _$PlaylistTrackLinksCWProxy {
  const _$PlaylistTrackLinksCWProxyImpl(this._value);

  final PlaylistTrackLinks _value;

  @override
  PlaylistTrackLinks playlist(Link playlist) => call(playlist: playlist);

  @override
  PlaylistTrackLinks self(Link self) => call(self: self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PlaylistTrackLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PlaylistTrackLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PlaylistTrackLinks call({
    Object? playlist = const $CopyWithPlaceholder(),
    Object? self = const $CopyWithPlaceholder(),
  }) {
    return PlaylistTrackLinks(
      playlist: playlist == const $CopyWithPlaceholder() || playlist == null
          ? _value.playlist
          // ignore: cast_nullable_to_non_nullable
          : playlist as Link,
      self: self == const $CopyWithPlaceholder() || self == null
          ? _value.self
          // ignore: cast_nullable_to_non_nullable
          : self as Link,
    );
  }
}

extension $PlaylistTrackLinksCopyWith on PlaylistTrackLinks {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPlaylistTrackLinks.copyWith(...)` or `instanceOfPlaylistTrackLinks.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PlaylistTrackLinksCWProxy get copyWith =>
      _$PlaylistTrackLinksCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlaylistTrackLinks _$PlaylistTrackLinksFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PlaylistTrackLinks', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['playlist', 'self']);
      final val = PlaylistTrackLinks(
        playlist: $checkedConvert(
          'playlist',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
        self: $checkedConvert(
          'self',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$PlaylistTrackLinksToJson(PlaylistTrackLinks instance) =>
    <String, dynamic>{
      'playlist': instance.playlist.toJson(),
      'self': instance.self.toJson(),
    };
