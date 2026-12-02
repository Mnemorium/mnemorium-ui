// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'asset_audio_links.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AssetAudioLinksCWProxy {
  AssetAudioLinks content(Link content);

  AssetAudioLinks file(Link file);

  AssetAudioLinks self(Link self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AssetAudioLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AssetAudioLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  AssetAudioLinks call({Link content, Link file, Link self});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAssetAudioLinks.copyWith(...)` or call `instanceOfAssetAudioLinks.copyWith.fieldName(value)` for a single field.
class _$AssetAudioLinksCWProxyImpl implements _$AssetAudioLinksCWProxy {
  const _$AssetAudioLinksCWProxyImpl(this._value);

  final AssetAudioLinks _value;

  @override
  AssetAudioLinks content(Link content) => call(content: content);

  @override
  AssetAudioLinks file(Link file) => call(file: file);

  @override
  AssetAudioLinks self(Link self) => call(self: self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AssetAudioLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AssetAudioLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AssetAudioLinks call({
    Object? content = const $CopyWithPlaceholder(),
    Object? file = const $CopyWithPlaceholder(),
    Object? self = const $CopyWithPlaceholder(),
  }) {
    return AssetAudioLinks(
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

extension $AssetAudioLinksCopyWith on AssetAudioLinks {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAssetAudioLinks.copyWith(...)` or `instanceOfAssetAudioLinks.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AssetAudioLinksCWProxy get copyWith => _$AssetAudioLinksCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AssetAudioLinks _$AssetAudioLinksFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AssetAudioLinks', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['content', 'file', 'self']);
      final val = AssetAudioLinks(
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

Map<String, dynamic> _$AssetAudioLinksToJson(AssetAudioLinks instance) =>
    <String, dynamic>{
      'content': instance.content.toJson(),
      'file': instance.file.toJson(),
      'self': instance.self.toJson(),
    };
