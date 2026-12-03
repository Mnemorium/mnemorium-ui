// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'image_links.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ImageLinksCWProxy {
  ImageLinks content(Link content);

  ImageLinks file(Link file);

  ImageLinks self(Link self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ImageLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ImageLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  ImageLinks call({Link content, Link file, Link self});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfImageLinks.copyWith(...)` or call `instanceOfImageLinks.copyWith.fieldName(value)` for a single field.
class _$ImageLinksCWProxyImpl implements _$ImageLinksCWProxy {
  const _$ImageLinksCWProxyImpl(this._value);

  final ImageLinks _value;

  @override
  ImageLinks content(Link content) => call(content: content);

  @override
  ImageLinks file(Link file) => call(file: file);

  @override
  ImageLinks self(Link self) => call(self: self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ImageLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ImageLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ImageLinks call({
    Object? content = const $CopyWithPlaceholder(),
    Object? file = const $CopyWithPlaceholder(),
    Object? self = const $CopyWithPlaceholder(),
  }) {
    return ImageLinks(
      content: content == const $CopyWithPlaceholder() || content == null
          ? _value.content
          // ignore: cast_nullable_to_non_nullable
          : content as Link,
      file: file == const $CopyWithPlaceholder() || file == null
          ? _value.file
          // ignore: cast_nullable_to_non_nullable
          : file as Link,
      self: self == const $CopyWithPlaceholder() || self == null
          ? _value.self
          // ignore: cast_nullable_to_non_nullable
          : self as Link,
    );
  }
}

extension $ImageLinksCopyWith on ImageLinks {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfImageLinks.copyWith(...)` or `instanceOfImageLinks.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ImageLinksCWProxy get copyWith => _$ImageLinksCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ImageLinks _$ImageLinksFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ImageLinks', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['content', 'file', 'self']);
      final val = ImageLinks(
        content: $checkedConvert(
          'content',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
        file: $checkedConvert(
          'file',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
        self: $checkedConvert(
          'self',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ImageLinksToJson(ImageLinks instance) =>
    <String, dynamic>{
      'content': instance.content.toJson(),
      'file': instance.file.toJson(),
      'self': instance.self.toJson(),
    };
