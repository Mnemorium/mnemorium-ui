// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'asset_video_links.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AssetVideoLinksCWProxy {
  AssetVideoLinks content(Link content);

  AssetVideoLinks file(Link file);

  AssetVideoLinks self(Link self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AssetVideoLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AssetVideoLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  AssetVideoLinks call({Link content, Link file, Link self});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAssetVideoLinks.copyWith(...)` or call `instanceOfAssetVideoLinks.copyWith.fieldName(value)` for a single field.
class _$AssetVideoLinksCWProxyImpl implements _$AssetVideoLinksCWProxy {
  const _$AssetVideoLinksCWProxyImpl(this._value);

  final AssetVideoLinks _value;

  @override
  AssetVideoLinks content(Link content) => call(content: content);

  @override
  AssetVideoLinks file(Link file) => call(file: file);

  @override
  AssetVideoLinks self(Link self) => call(self: self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AssetVideoLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AssetVideoLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AssetVideoLinks call({
    Object? content = const $CopyWithPlaceholder(),
    Object? file = const $CopyWithPlaceholder(),
    Object? self = const $CopyWithPlaceholder(),
  }) {
    return AssetVideoLinks(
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

extension $AssetVideoLinksCopyWith on AssetVideoLinks {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAssetVideoLinks.copyWith(...)` or `instanceOfAssetVideoLinks.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AssetVideoLinksCWProxy get copyWith => _$AssetVideoLinksCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AssetVideoLinks _$AssetVideoLinksFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AssetVideoLinks', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['content', 'file', 'self']);
      final val = AssetVideoLinks(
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

Map<String, dynamic> _$AssetVideoLinksToJson(AssetVideoLinks instance) =>
    <String, dynamic>{
      'content': instance.content.toJson(),
      'file': instance.file.toJson(),
      'self': instance.self.toJson(),
    };
