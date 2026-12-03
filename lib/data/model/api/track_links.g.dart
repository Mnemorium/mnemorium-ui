// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'track_links.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$TrackLinksCWProxy {
  TrackLinks album(Link album);

  TrackLinks medium(Link medium);

  TrackLinks self(Link self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `TrackLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// TrackLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  TrackLinks call({Link album, Link medium, Link self});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfTrackLinks.copyWith(...)` or call `instanceOfTrackLinks.copyWith.fieldName(value)` for a single field.
class _$TrackLinksCWProxyImpl implements _$TrackLinksCWProxy {
  const _$TrackLinksCWProxyImpl(this._value);

  final TrackLinks _value;

  @override
  TrackLinks album(Link album) => call(album: album);

  @override
  TrackLinks medium(Link medium) => call(medium: medium);

  @override
  TrackLinks self(Link self) => call(self: self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `TrackLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// TrackLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  TrackLinks call({
    Object? album = const $CopyWithPlaceholder(),
    Object? medium = const $CopyWithPlaceholder(),
    Object? self = const $CopyWithPlaceholder(),
  }) {
    return TrackLinks(
      album: album == const $CopyWithPlaceholder() || album == null
          ? _value.album
          // ignore: cast_nullable_to_non_nullable
          : album as Link,
      medium: medium == const $CopyWithPlaceholder() || medium == null
          ? _value.medium
          // ignore: cast_nullable_to_non_nullable
          : medium as Link,
      self: self == const $CopyWithPlaceholder() || self == null
          ? _value.self
          // ignore: cast_nullable_to_non_nullable
          : self as Link,
    );
  }
}

extension $TrackLinksCopyWith on TrackLinks {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfTrackLinks.copyWith(...)` or `instanceOfTrackLinks.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$TrackLinksCWProxy get copyWith => _$TrackLinksCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TrackLinks _$TrackLinksFromJson(Map<String, dynamic> json) =>
    $checkedCreate('TrackLinks', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['album', 'medium', 'self']);
      final val = TrackLinks(
        album: $checkedConvert(
          'album',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
        medium: $checkedConvert(
          'medium',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
        self: $checkedConvert(
          'self',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$TrackLinksToJson(TrackLinks instance) =>
    <String, dynamic>{
      'album': instance.album.toJson(),
      'medium': instance.medium.toJson(),
      'self': instance.self.toJson(),
    };
