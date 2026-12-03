// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_music_group_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PostMusicGroupRequestCWProxy {
  PostMusicGroupRequest coverImageId(int? coverImageId);

  PostMusicGroupRequest name(String name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PostMusicGroupRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PostMusicGroupRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  PostMusicGroupRequest call({int? coverImageId, String name});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPostMusicGroupRequest.copyWith(...)` or call `instanceOfPostMusicGroupRequest.copyWith.fieldName(value)` for a single field.
class _$PostMusicGroupRequestCWProxyImpl
    implements _$PostMusicGroupRequestCWProxy {
  const _$PostMusicGroupRequestCWProxyImpl(this._value);

  final PostMusicGroupRequest _value;

  @override
  PostMusicGroupRequest coverImageId(int? coverImageId) =>
      call(coverImageId: coverImageId);

  @override
  PostMusicGroupRequest name(String name) => call(name: name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PostMusicGroupRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PostMusicGroupRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PostMusicGroupRequest call({
    Object? coverImageId = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
  }) {
    return PostMusicGroupRequest(
      coverImageId: coverImageId == const $CopyWithPlaceholder()
          ? _value.coverImageId
          // ignore: cast_nullable_to_non_nullable
          : coverImageId as int?,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
    );
  }
}

extension $PostMusicGroupRequestCopyWith on PostMusicGroupRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPostMusicGroupRequest.copyWith(...)` or `instanceOfPostMusicGroupRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PostMusicGroupRequestCWProxy get copyWith =>
      _$PostMusicGroupRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostMusicGroupRequest _$PostMusicGroupRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PostMusicGroupRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['name']);
  final val = PostMusicGroupRequest(
    coverImageId: $checkedConvert(
      'cover_image_id',
      (v) => (v as num?)?.toInt(),
    ),
    name: $checkedConvert('name', (v) => v as String),
  );
  return val;
}, fieldKeyMap: const {'coverImageId': 'cover_image_id'});

Map<String, dynamic> _$PostMusicGroupRequestToJson(
  PostMusicGroupRequest instance,
) => <String, dynamic>{
  'cover_image_id': ?instance.coverImageId,
  'name': instance.name,
};
