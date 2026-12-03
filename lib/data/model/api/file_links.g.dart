// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_links.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$FileLinksCWProxy {
  FileLinks audio(Link? audio);

  FileLinks content(Link content);

  FileLinks image(Link? image);

  FileLinks owner(Link owner);

  FileLinks self(Link self);

  FileLinks video(Link? video);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `FileLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// FileLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  FileLinks call({
    Link? audio,
    Link content,
    Link? image,
    Link owner,
    Link self,
    Link? video,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfFileLinks.copyWith(...)` or call `instanceOfFileLinks.copyWith.fieldName(value)` for a single field.
class _$FileLinksCWProxyImpl implements _$FileLinksCWProxy {
  const _$FileLinksCWProxyImpl(this._value);

  final FileLinks _value;

  @override
  FileLinks audio(Link? audio) => call(audio: audio);

  @override
  FileLinks content(Link content) => call(content: content);

  @override
  FileLinks image(Link? image) => call(image: image);

  @override
  FileLinks owner(Link owner) => call(owner: owner);

  @override
  FileLinks self(Link self) => call(self: self);

  @override
  FileLinks video(Link? video) => call(video: video);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `FileLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// FileLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  FileLinks call({
    Object? audio = const $CopyWithPlaceholder(),
    Object? content = const $CopyWithPlaceholder(),
    Object? image = const $CopyWithPlaceholder(),
    Object? owner = const $CopyWithPlaceholder(),
    Object? self = const $CopyWithPlaceholder(),
    Object? video = const $CopyWithPlaceholder(),
  }) {
    return FileLinks(
      audio: audio == const $CopyWithPlaceholder()
          ? _value.audio
          // ignore: cast_nullable_to_non_nullable
          : audio as Link?,
      content: content == const $CopyWithPlaceholder() || content == null
          ? _value.content
          // ignore: cast_nullable_to_non_nullable
          : content as Link,
      image: image == const $CopyWithPlaceholder()
          ? _value.image
          // ignore: cast_nullable_to_non_nullable
          : image as Link?,
      owner: owner == const $CopyWithPlaceholder() || owner == null
          ? _value.owner
          // ignore: cast_nullable_to_non_nullable
          : owner as Link,
      self: self == const $CopyWithPlaceholder() || self == null
          ? _value.self
          // ignore: cast_nullable_to_non_nullable
          : self as Link,
      video: video == const $CopyWithPlaceholder()
          ? _value.video
          // ignore: cast_nullable_to_non_nullable
          : video as Link?,
    );
  }
}

extension $FileLinksCopyWith on FileLinks {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfFileLinks.copyWith(...)` or `instanceOfFileLinks.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$FileLinksCWProxy get copyWith => _$FileLinksCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FileLinks _$FileLinksFromJson(Map<String, dynamic> json) =>
    $checkedCreate('FileLinks', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['content', 'owner', 'self']);
      final val = FileLinks(
        audio: $checkedConvert(
          'audio',
          (v) => v == null ? null : Link.fromJson(v as Map<String, dynamic>),
        ),
        content: $checkedConvert(
          'content',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
        image: $checkedConvert(
          'image',
          (v) => v == null ? null : Link.fromJson(v as Map<String, dynamic>),
        ),
        owner: $checkedConvert(
          'owner',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
        self: $checkedConvert(
          'self',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
        video: $checkedConvert(
          'video',
          (v) => v == null ? null : Link.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$FileLinksToJson(FileLinks instance) => <String, dynamic>{
  'audio': ?instance.audio?.toJson(),
  'content': instance.content.toJson(),
  'image': ?instance.image?.toJson(),
  'owner': instance.owner.toJson(),
  'self': instance.self.toJson(),
  'video': ?instance.video?.toJson(),
};
