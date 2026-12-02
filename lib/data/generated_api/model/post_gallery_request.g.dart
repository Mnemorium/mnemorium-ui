// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_gallery_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PostGalleryRequestCWProxy {
  PostGalleryRequest isPublic(bool? isPublic);

  PostGalleryRequest name(String name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PostGalleryRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PostGalleryRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  PostGalleryRequest call({bool? isPublic, String name});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPostGalleryRequest.copyWith(...)` or call `instanceOfPostGalleryRequest.copyWith.fieldName(value)` for a single field.
class _$PostGalleryRequestCWProxyImpl implements _$PostGalleryRequestCWProxy {
  const _$PostGalleryRequestCWProxyImpl(this._value);

  final PostGalleryRequest _value;

  @override
  PostGalleryRequest isPublic(bool? isPublic) => call(isPublic: isPublic);

  @override
  PostGalleryRequest name(String name) => call(name: name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PostGalleryRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PostGalleryRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PostGalleryRequest call({
    Object? isPublic = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
  }) {
    return PostGalleryRequest(
      isPublic: isPublic == const $CopyWithPlaceholder()
          ? _value.isPublic
          // ignore: cast_nullable_to_non_nullable
          : isPublic as bool?,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
    );
  }
}

extension $PostGalleryRequestCopyWith on PostGalleryRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPostGalleryRequest.copyWith(...)` or `instanceOfPostGalleryRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PostGalleryRequestCWProxy get copyWith =>
      _$PostGalleryRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostGalleryRequest _$PostGalleryRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('PostGalleryRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['name']);
      final val = PostGalleryRequest(
        isPublic: $checkedConvert('is_public', (v) => v as bool?),
        name: $checkedConvert('name', (v) => v as String),
      );
      return val;
    }, fieldKeyMap: const {'isPublic': 'is_public'});

Map<String, dynamic> _$PostGalleryRequestToJson(PostGalleryRequest instance) =>
    <String, dynamic>{'is_public': ?instance.isPublic, 'name': instance.name};
