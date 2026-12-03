// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medium_links.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MediumLinksCWProxy {
  MediumLinks album(Link album);

  MediumLinks self(Link self);

  MediumLinks tracks(Link tracks);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MediumLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MediumLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  MediumLinks call({Link album, Link self, Link tracks});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMediumLinks.copyWith(...)` or call `instanceOfMediumLinks.copyWith.fieldName(value)` for a single field.
class _$MediumLinksCWProxyImpl implements _$MediumLinksCWProxy {
  const _$MediumLinksCWProxyImpl(this._value);

  final MediumLinks _value;

  @override
  MediumLinks album(Link album) => call(album: album);

  @override
  MediumLinks self(Link self) => call(self: self);

  @override
  MediumLinks tracks(Link tracks) => call(tracks: tracks);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MediumLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MediumLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MediumLinks call({
    Object? album = const $CopyWithPlaceholder(),
    Object? self = const $CopyWithPlaceholder(),
    Object? tracks = const $CopyWithPlaceholder(),
  }) {
    return MediumLinks(
      album: album == const $CopyWithPlaceholder() || album == null
          ? _value.album
          // ignore: cast_nullable_to_non_nullable
          : album as Link,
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

extension $MediumLinksCopyWith on MediumLinks {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMediumLinks.copyWith(...)` or `instanceOfMediumLinks.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MediumLinksCWProxy get copyWith => _$MediumLinksCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MediumLinks _$MediumLinksFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MediumLinks', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['album', 'self', 'tracks']);
      final val = MediumLinks(
        album: $checkedConvert(
          'album',
          (v) => Link.fromJson(v as Map<String, dynamic>),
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

Map<String, dynamic> _$MediumLinksToJson(MediumLinks instance) =>
    <String, dynamic>{
      'album': instance.album.toJson(),
      'self': instance.self.toJson(),
      'tracks': instance.tracks.toJson(),
    };
