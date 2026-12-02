// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_playlist_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PostPlaylistRequestCWProxy {
  PostPlaylistRequest coverImageId(int? coverImageId);

  PostPlaylistRequest isPublic(bool? isPublic);

  PostPlaylistRequest name(String name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PostPlaylistRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PostPlaylistRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  PostPlaylistRequest call({int? coverImageId, bool? isPublic, String name});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPostPlaylistRequest.copyWith(...)` or call `instanceOfPostPlaylistRequest.copyWith.fieldName(value)` for a single field.
class _$PostPlaylistRequestCWProxyImpl implements _$PostPlaylistRequestCWProxy {
  const _$PostPlaylistRequestCWProxyImpl(this._value);

  final PostPlaylistRequest _value;

  @override
  PostPlaylistRequest coverImageId(int? coverImageId) =>
      call(coverImageId: coverImageId);

  @override
  PostPlaylistRequest isPublic(bool? isPublic) => call(isPublic: isPublic);

  @override
  PostPlaylistRequest name(String name) => call(name: name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PostPlaylistRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PostPlaylistRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PostPlaylistRequest call({
    Object? coverImageId = const $CopyWithPlaceholder(),
    Object? isPublic = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
  }) {
    return PostPlaylistRequest(
      coverImageId: coverImageId == const $CopyWithPlaceholder()
          ? _value.coverImageId
          // ignore: cast_nullable_to_non_nullable
          : coverImageId as int?,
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

extension $PostPlaylistRequestCopyWith on PostPlaylistRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPostPlaylistRequest.copyWith(...)` or `instanceOfPostPlaylistRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PostPlaylistRequestCWProxy get copyWith =>
      _$PostPlaylistRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostPlaylistRequest _$PostPlaylistRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'PostPlaylistRequest',
      json,
      ($checkedConvert) {
        $checkKeys(json, requiredKeys: const ['name']);
        final val = PostPlaylistRequest(
          coverImageId: $checkedConvert(
            'cover_image_id',
            (v) => (v as num?)?.toInt(),
          ),
          isPublic: $checkedConvert('is_public', (v) => v as bool?),
          name: $checkedConvert('name', (v) => v as String),
        );
        return val;
      },
      fieldKeyMap: const {
        'coverImageId': 'cover_image_id',
        'isPublic': 'is_public',
      },
    );

Map<String, dynamic> _$PostPlaylistRequestToJson(
  PostPlaylistRequest instance,
) => <String, dynamic>{
  'cover_image_id': ?instance.coverImageId,
  'is_public': ?instance.isPublic,
  'name': instance.name,
};
