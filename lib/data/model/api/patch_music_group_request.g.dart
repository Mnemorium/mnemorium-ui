// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patch_music_group_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PatchMusicGroupRequestCWProxy {
  PatchMusicGroupRequest coverImageId(int? coverImageId);

  PatchMusicGroupRequest name(String? name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PatchMusicGroupRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PatchMusicGroupRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  PatchMusicGroupRequest call({int? coverImageId, String? name});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPatchMusicGroupRequest.copyWith(...)` or call `instanceOfPatchMusicGroupRequest.copyWith.fieldName(value)` for a single field.
class _$PatchMusicGroupRequestCWProxyImpl
    implements _$PatchMusicGroupRequestCWProxy {
  const _$PatchMusicGroupRequestCWProxyImpl(this._value);

  final PatchMusicGroupRequest _value;

  @override
  PatchMusicGroupRequest coverImageId(int? coverImageId) =>
      call(coverImageId: coverImageId);

  @override
  PatchMusicGroupRequest name(String? name) => call(name: name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PatchMusicGroupRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PatchMusicGroupRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PatchMusicGroupRequest call({
    Object? coverImageId = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
  }) {
    return PatchMusicGroupRequest(
      coverImageId: coverImageId == const $CopyWithPlaceholder()
          ? _value.coverImageId
          // ignore: cast_nullable_to_non_nullable
          : coverImageId as int?,
      name: name == const $CopyWithPlaceholder()
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String?,
    );
  }
}

extension $PatchMusicGroupRequestCopyWith on PatchMusicGroupRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPatchMusicGroupRequest.copyWith(...)` or `instanceOfPatchMusicGroupRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PatchMusicGroupRequestCWProxy get copyWith =>
      _$PatchMusicGroupRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PatchMusicGroupRequest _$PatchMusicGroupRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PatchMusicGroupRequest', json, ($checkedConvert) {
  final val = PatchMusicGroupRequest(
    coverImageId: $checkedConvert(
      'cover_image_id',
      (v) => (v as num?)?.toInt(),
    ),
    name: $checkedConvert('name', (v) => v as String?),
  );
  return val;
}, fieldKeyMap: const {'coverImageId': 'cover_image_id'});

Map<String, dynamic> _$PatchMusicGroupRequestToJson(
  PatchMusicGroupRequest instance,
) => <String, dynamic>{
  'cover_image_id': ?instance.coverImageId,
  'name': ?instance.name,
};
