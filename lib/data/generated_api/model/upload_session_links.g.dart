// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_session_links.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$UploadSessionLinksCWProxy {
  UploadSessionLinks chunk(Link chunk);

  UploadSessionLinks complete(Link complete);

  UploadSessionLinks self(Link self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `UploadSessionLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// UploadSessionLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  UploadSessionLinks call({Link chunk, Link complete, Link self});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfUploadSessionLinks.copyWith(...)` or call `instanceOfUploadSessionLinks.copyWith.fieldName(value)` for a single field.
class _$UploadSessionLinksCWProxyImpl implements _$UploadSessionLinksCWProxy {
  const _$UploadSessionLinksCWProxyImpl(this._value);

  final UploadSessionLinks _value;

  @override
  UploadSessionLinks chunk(Link chunk) => call(chunk: chunk);

  @override
  UploadSessionLinks complete(Link complete) => call(complete: complete);

  @override
  UploadSessionLinks self(Link self) => call(self: self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `UploadSessionLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// UploadSessionLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  UploadSessionLinks call({
    Object? chunk = const $CopyWithPlaceholder(),
    Object? complete = const $CopyWithPlaceholder(),
    Object? self = const $CopyWithPlaceholder(),
  }) {
    return UploadSessionLinks(
      chunk: chunk == const $CopyWithPlaceholder() || chunk == null
          ? _value.chunk
          // ignore: cast_nullable_to_non_nullable
          : chunk as Link,
      complete: complete == const $CopyWithPlaceholder() || complete == null
          ? _value.complete
          // ignore: cast_nullable_to_non_nullable
          : complete as Link,
      self: self == const $CopyWithPlaceholder() || self == null
          ? _value.self
          // ignore: cast_nullable_to_non_nullable
          : self as Link,
    );
  }
}

extension $UploadSessionLinksCopyWith on UploadSessionLinks {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfUploadSessionLinks.copyWith(...)` or `instanceOfUploadSessionLinks.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$UploadSessionLinksCWProxy get copyWith =>
      _$UploadSessionLinksCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UploadSessionLinks _$UploadSessionLinksFromJson(Map<String, dynamic> json) =>
    $checkedCreate('UploadSessionLinks', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['chunk', 'complete', 'self']);
      final val = UploadSessionLinks(
        chunk: $checkedConvert(
          'chunk',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
        complete: $checkedConvert(
          'complete',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
        self: $checkedConvert(
          'self',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$UploadSessionLinksToJson(UploadSessionLinks instance) =>
    <String, dynamic>{
      'chunk': instance.chunk.toJson(),
      'complete': instance.complete.toJson(),
      'self': instance.self.toJson(),
    };
