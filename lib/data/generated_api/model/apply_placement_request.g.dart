// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'apply_placement_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ApplyPlacementRequestCWProxy {
  ApplyPlacementRequest mediumIndex(int mediumIndex);

  ApplyPlacementRequest recordingId(int recordingId);

  ApplyPlacementRequest trackIndex(int trackIndex);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ApplyPlacementRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ApplyPlacementRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  ApplyPlacementRequest call({
    int mediumIndex,
    int recordingId,
    int trackIndex,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfApplyPlacementRequest.copyWith(...)` or call `instanceOfApplyPlacementRequest.copyWith.fieldName(value)` for a single field.
class _$ApplyPlacementRequestCWProxyImpl
    implements _$ApplyPlacementRequestCWProxy {
  const _$ApplyPlacementRequestCWProxyImpl(this._value);

  final ApplyPlacementRequest _value;

  @override
  ApplyPlacementRequest mediumIndex(int mediumIndex) =>
      call(mediumIndex: mediumIndex);

  @override
  ApplyPlacementRequest recordingId(int recordingId) =>
      call(recordingId: recordingId);

  @override
  ApplyPlacementRequest trackIndex(int trackIndex) =>
      call(trackIndex: trackIndex);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ApplyPlacementRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ApplyPlacementRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ApplyPlacementRequest call({
    Object? mediumIndex = const $CopyWithPlaceholder(),
    Object? recordingId = const $CopyWithPlaceholder(),
    Object? trackIndex = const $CopyWithPlaceholder(),
  }) {
    return ApplyPlacementRequest(
      mediumIndex:
          mediumIndex == const $CopyWithPlaceholder() || mediumIndex == null
          ? _value.mediumIndex
          // ignore: cast_nullable_to_non_nullable
          : mediumIndex as int,
      recordingId:
          recordingId == const $CopyWithPlaceholder() || recordingId == null
          ? _value.recordingId
          // ignore: cast_nullable_to_non_nullable
          : recordingId as int,
      trackIndex:
          trackIndex == const $CopyWithPlaceholder() || trackIndex == null
          ? _value.trackIndex
          // ignore: cast_nullable_to_non_nullable
          : trackIndex as int,
    );
  }
}

extension $ApplyPlacementRequestCopyWith on ApplyPlacementRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfApplyPlacementRequest.copyWith(...)` or `instanceOfApplyPlacementRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ApplyPlacementRequestCWProxy get copyWith =>
      _$ApplyPlacementRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApplyPlacementRequest _$ApplyPlacementRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'ApplyPlacementRequest',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const ['medium_index', 'recording_id', 'track_index'],
    );
    final val = ApplyPlacementRequest(
      mediumIndex: $checkedConvert('medium_index', (v) => (v as num).toInt()),
      recordingId: $checkedConvert('recording_id', (v) => (v as num).toInt()),
      trackIndex: $checkedConvert('track_index', (v) => (v as num).toInt()),
    );
    return val;
  },
  fieldKeyMap: const {
    'mediumIndex': 'medium_index',
    'recordingId': 'recording_id',
    'trackIndex': 'track_index',
  },
);

Map<String, dynamic> _$ApplyPlacementRequestToJson(
  ApplyPlacementRequest instance,
) => <String, dynamic>{
  'medium_index': instance.mediumIndex,
  'recording_id': instance.recordingId,
  'track_index': instance.trackIndex,
};
