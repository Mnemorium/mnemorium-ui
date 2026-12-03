// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patch_album_track_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PatchAlbumTrackRequestCWProxy {
  PatchAlbumTrackRequest isrcCode(String? isrcCode);

  PatchAlbumTrackRequest name(String? name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PatchAlbumTrackRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PatchAlbumTrackRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  PatchAlbumTrackRequest call({String? isrcCode, String? name});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPatchAlbumTrackRequest.copyWith(...)` or call `instanceOfPatchAlbumTrackRequest.copyWith.fieldName(value)` for a single field.
class _$PatchAlbumTrackRequestCWProxyImpl
    implements _$PatchAlbumTrackRequestCWProxy {
  const _$PatchAlbumTrackRequestCWProxyImpl(this._value);

  final PatchAlbumTrackRequest _value;

  @override
  PatchAlbumTrackRequest isrcCode(String? isrcCode) => call(isrcCode: isrcCode);

  @override
  PatchAlbumTrackRequest name(String? name) => call(name: name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PatchAlbumTrackRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PatchAlbumTrackRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PatchAlbumTrackRequest call({
    Object? isrcCode = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
  }) {
    return PatchAlbumTrackRequest(
      isrcCode: isrcCode == const $CopyWithPlaceholder()
          ? _value.isrcCode
          // ignore: cast_nullable_to_non_nullable
          : isrcCode as String?,
      name: name == const $CopyWithPlaceholder()
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String?,
    );
  }
}

extension $PatchAlbumTrackRequestCopyWith on PatchAlbumTrackRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPatchAlbumTrackRequest.copyWith(...)` or `instanceOfPatchAlbumTrackRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PatchAlbumTrackRequestCWProxy get copyWith =>
      _$PatchAlbumTrackRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PatchAlbumTrackRequest _$PatchAlbumTrackRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PatchAlbumTrackRequest', json, ($checkedConvert) {
  final val = PatchAlbumTrackRequest(
    isrcCode: $checkedConvert('isrc_code', (v) => v as String?),
    name: $checkedConvert('name', (v) => v as String?),
  );
  return val;
}, fieldKeyMap: const {'isrcCode': 'isrc_code'});

Map<String, dynamic> _$PatchAlbumTrackRequestToJson(
  PatchAlbumTrackRequest instance,
) => <String, dynamic>{'isrc_code': ?instance.isrcCode, 'name': ?instance.name};
