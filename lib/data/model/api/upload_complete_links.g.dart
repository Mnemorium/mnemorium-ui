// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_complete_links.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$UploadCompleteLinksCWProxy {
  UploadCompleteLinks file(Link file);

  UploadCompleteLinks self(Link self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `UploadCompleteLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// UploadCompleteLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  UploadCompleteLinks call({Link file, Link self});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfUploadCompleteLinks.copyWith(...)` or call `instanceOfUploadCompleteLinks.copyWith.fieldName(value)` for a single field.
class _$UploadCompleteLinksCWProxyImpl implements _$UploadCompleteLinksCWProxy {
  const _$UploadCompleteLinksCWProxyImpl(this._value);

  final UploadCompleteLinks _value;

  @override
  UploadCompleteLinks file(Link file) => call(file: file);

  @override
  UploadCompleteLinks self(Link self) => call(self: self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `UploadCompleteLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// UploadCompleteLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  UploadCompleteLinks call({
    Object? file = const $CopyWithPlaceholder(),
    Object? self = const $CopyWithPlaceholder(),
  }) {
    return UploadCompleteLinks(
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

extension $UploadCompleteLinksCopyWith on UploadCompleteLinks {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfUploadCompleteLinks.copyWith(...)` or `instanceOfUploadCompleteLinks.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$UploadCompleteLinksCWProxy get copyWith =>
      _$UploadCompleteLinksCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UploadCompleteLinks _$UploadCompleteLinksFromJson(Map<String, dynamic> json) =>
    $checkedCreate('UploadCompleteLinks', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['file', 'self']);
      final val = UploadCompleteLinks(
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

Map<String, dynamic> _$UploadCompleteLinksToJson(
  UploadCompleteLinks instance,
) => <String, dynamic>{
  'file': instance.file.toJson(),
  'self': instance.self.toJson(),
};
