//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'apply_placement_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ApplyPlacementRequest {
  /// Returns a new [ApplyPlacementRequest] instance.
  ApplyPlacementRequest({
    required this.mediumIndex,

    required this.recordingId,

    required this.trackIndex,
  });

  // minimum: 0
  @JsonKey(name: r'medium_index', required: true, includeIfNull: false)
  final int mediumIndex;

  @JsonKey(name: r'recording_id', required: true, includeIfNull: false)
  final int recordingId;

  // minimum: 0
  @JsonKey(name: r'track_index', required: true, includeIfNull: false)
  final int trackIndex;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ApplyPlacementRequest &&
          other.mediumIndex == mediumIndex &&
          other.recordingId == recordingId &&
          other.trackIndex == trackIndex;

  @override
  int get hashCode =>
      mediumIndex.hashCode + recordingId.hashCode + trackIndex.hashCode;

  factory ApplyPlacementRequest.fromJson(Map<String, dynamic> json) =>
      _$ApplyPlacementRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ApplyPlacementRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
