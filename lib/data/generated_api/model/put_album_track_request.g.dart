// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'put_album_track_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PutAlbumTrackRequestCWProxy {
  PutAlbumTrackRequest recordingId(int recordingId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PutAlbumTrackRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PutAlbumTrackRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  PutAlbumTrackRequest call({int recordingId});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPutAlbumTrackRequest.copyWith(...)` or call `instanceOfPutAlbumTrackRequest.copyWith.fieldName(value)` for a single field.
class _$PutAlbumTrackRequestCWProxyImpl
    implements _$PutAlbumTrackRequestCWProxy {
  const _$PutAlbumTrackRequestCWProxyImpl(this._value);

  final PutAlbumTrackRequest _value;

  @override
  PutAlbumTrackRequest recordingId(int recordingId) =>
      call(recordingId: recordingId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PutAlbumTrackRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PutAlbumTrackRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PutAlbumTrackRequest call({
    Object? recordingId = const $CopyWithPlaceholder(),
  }) {
    return PutAlbumTrackRequest(
      recordingId:
          recordingId == const $CopyWithPlaceholder() || recordingId == null
          ? _value.recordingId
          // ignore: cast_nullable_to_non_nullable
          : recordingId as int,
    );
  }
}

extension $PutAlbumTrackRequestCopyWith on PutAlbumTrackRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPutAlbumTrackRequest.copyWith(...)` or `instanceOfPutAlbumTrackRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PutAlbumTrackRequestCWProxy get copyWith =>
      _$PutAlbumTrackRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PutAlbumTrackRequest _$PutAlbumTrackRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PutAlbumTrackRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['recording_id']);
  final val = PutAlbumTrackRequest(
    recordingId: $checkedConvert('recording_id', (v) => (v as num).toInt()),
  );
  return val;
}, fieldKeyMap: const {'recordingId': 'recording_id'});

Map<String, dynamic> _$PutAlbumTrackRequestToJson(
  PutAlbumTrackRequest instance,
) => <String, dynamic>{'recording_id': instance.recordingId};
