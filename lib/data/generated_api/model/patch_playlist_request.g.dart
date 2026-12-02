// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patch_playlist_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PatchPlaylistRequestCWProxy {
  PatchPlaylistRequest addTrack(AddPlaylistTrackRequest? addTrack);

  PatchPlaylistRequest coverImageId(int? coverImageId);

  PatchPlaylistRequest isPublic(bool? isPublic);

  PatchPlaylistRequest name(String? name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PatchPlaylistRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PatchPlaylistRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  PatchPlaylistRequest call({
    AddPlaylistTrackRequest? addTrack,
    int? coverImageId,
    bool? isPublic,
    String? name,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPatchPlaylistRequest.copyWith(...)` or call `instanceOfPatchPlaylistRequest.copyWith.fieldName(value)` for a single field.
class _$PatchPlaylistRequestCWProxyImpl
    implements _$PatchPlaylistRequestCWProxy {
  const _$PatchPlaylistRequestCWProxyImpl(this._value);

  final PatchPlaylistRequest _value;

  @override
  PatchPlaylistRequest addTrack(AddPlaylistTrackRequest? addTrack) =>
      call(addTrack: addTrack);

  @override
  PatchPlaylistRequest coverImageId(int? coverImageId) =>
      call(coverImageId: coverImageId);

  @override
  PatchPlaylistRequest isPublic(bool? isPublic) => call(isPublic: isPublic);

  @override
  PatchPlaylistRequest name(String? name) => call(name: name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PatchPlaylistRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PatchPlaylistRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PatchPlaylistRequest call({
    Object? addTrack = const $CopyWithPlaceholder(),
    Object? coverImageId = const $CopyWithPlaceholder(),
    Object? isPublic = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
  }) {
    return PatchPlaylistRequest(
      addTrack: addTrack == const $CopyWithPlaceholder()
          ? _value.addTrack
          // ignore: cast_nullable_to_non_nullable
          : addTrack as AddPlaylistTrackRequest?,
      coverImageId: coverImageId == const $CopyWithPlaceholder()
          ? _value.coverImageId
          // ignore: cast_nullable_to_non_nullable
          : coverImageId as int?,
      isPublic: isPublic == const $CopyWithPlaceholder()
          ? _value.isPublic
          // ignore: cast_nullable_to_non_nullable
          : isPublic as bool?,
      name: name == const $CopyWithPlaceholder()
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String?,
    );
  }
}

extension $PatchPlaylistRequestCopyWith on PatchPlaylistRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPatchPlaylistRequest.copyWith(...)` or `instanceOfPatchPlaylistRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PatchPlaylistRequestCWProxy get copyWith =>
      _$PatchPlaylistRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PatchPlaylistRequest _$PatchPlaylistRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'PatchPlaylistRequest',
  json,
  ($checkedConvert) {
    final val = PatchPlaylistRequest(
      addTrack: $checkedConvert(
        'add_track',
        (v) => v == null
            ? null
            : AddPlaylistTrackRequest.fromJson(v as Map<String, dynamic>),
      ),
      coverImageId: $checkedConvert(
        'cover_image_id',
        (v) => (v as num?)?.toInt(),
      ),
      isPublic: $checkedConvert('is_public', (v) => v as bool?),
      name: $checkedConvert('name', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'addTrack': 'add_track',
    'coverImageId': 'cover_image_id',
    'isPublic': 'is_public',
  },
);

Map<String, dynamic> _$PatchPlaylistRequestToJson(
  PatchPlaylistRequest instance,
) => <String, dynamic>{
  'add_track': ?instance.addTrack?.toJson(),
  'cover_image_id': ?instance.coverImageId,
  'is_public': ?instance.isPublic,
  'name': ?instance.name,
};
