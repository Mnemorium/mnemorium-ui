// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'music_group_links.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MusicGroupLinksCWProxy {
  MusicGroupLinks cover(Link? cover);

  MusicGroupLinks self(Link self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicGroupLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicGroupLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  MusicGroupLinks call({Link? cover, Link self});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMusicGroupLinks.copyWith(...)` or call `instanceOfMusicGroupLinks.copyWith.fieldName(value)` for a single field.
class _$MusicGroupLinksCWProxyImpl implements _$MusicGroupLinksCWProxy {
  const _$MusicGroupLinksCWProxyImpl(this._value);

  final MusicGroupLinks _value;

  @override
  MusicGroupLinks cover(Link? cover) => call(cover: cover);

  @override
  MusicGroupLinks self(Link self) => call(self: self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicGroupLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicGroupLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MusicGroupLinks call({
    Object? cover = const $CopyWithPlaceholder(),
    Object? self = const $CopyWithPlaceholder(),
  }) {
    return MusicGroupLinks(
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

extension $MusicGroupLinksCopyWith on MusicGroupLinks {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMusicGroupLinks.copyWith(...)` or `instanceOfMusicGroupLinks.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MusicGroupLinksCWProxy get copyWith => _$MusicGroupLinksCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MusicGroupLinks _$MusicGroupLinksFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MusicGroupLinks', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['self']);
      final val = MusicGroupLinks(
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

Map<String, dynamic> _$MusicGroupLinksToJson(MusicGroupLinks instance) =>
    <String, dynamic>{
      'cover': ?instance.cover?.toJson(),
      'self': instance.self.toJson(),
    };
