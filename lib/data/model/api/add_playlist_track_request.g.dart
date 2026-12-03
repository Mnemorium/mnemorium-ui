// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_playlist_track_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AddPlaylistTrackRequestCWProxy {
  AddPlaylistTrackRequest recordingId(int recordingId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AddPlaylistTrackRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AddPlaylistTrackRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  AddPlaylistTrackRequest call({int recordingId});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAddPlaylistTrackRequest.copyWith(...)` or call `instanceOfAddPlaylistTrackRequest.copyWith.fieldName(value)` for a single field.
class _$AddPlaylistTrackRequestCWProxyImpl
    implements _$AddPlaylistTrackRequestCWProxy {
  const _$AddPlaylistTrackRequestCWProxyImpl(this._value);

  final AddPlaylistTrackRequest _value;

  @override
  AddPlaylistTrackRequest recordingId(int recordingId) =>
      call(recordingId: recordingId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AddPlaylistTrackRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AddPlaylistTrackRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AddPlaylistTrackRequest call({
    Object? recordingId = const $CopyWithPlaceholder(),
  }) {
    return AddPlaylistTrackRequest(
      recordingId:
          recordingId == const $CopyWithPlaceholder() || recordingId == null
          ? _value.recordingId
          // ignore: cast_nullable_to_non_nullable
          : recordingId as int,
    );
  }
}

extension $AddPlaylistTrackRequestCopyWith on AddPlaylistTrackRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAddPlaylistTrackRequest.copyWith(...)` or `instanceOfAddPlaylistTrackRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AddPlaylistTrackRequestCWProxy get copyWith =>
      _$AddPlaylistTrackRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddPlaylistTrackRequest _$AddPlaylistTrackRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AddPlaylistTrackRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['recording_id']);
  final val = AddPlaylistTrackRequest(
    recordingId: $checkedConvert('recording_id', (v) => (v as num).toInt()),
  );
  return val;
}, fieldKeyMap: const {'recordingId': 'recording_id'});

Map<String, dynamic> _$AddPlaylistTrackRequestToJson(
  AddPlaylistTrackRequest instance,
) => <String, dynamic>{'recording_id': instance.recordingId};
