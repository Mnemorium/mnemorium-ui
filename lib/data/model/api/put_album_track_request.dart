//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'put_album_track_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PutAlbumTrackRequest {
  /// Returns a new [PutAlbumTrackRequest] instance.
  PutAlbumTrackRequest({required this.recordingId});

  @JsonKey(name: r'recording_id', required: true, includeIfNull: false)
  final int recordingId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PutAlbumTrackRequest && other.recordingId == recordingId;

  @override
  int get hashCode => recordingId.hashCode;

  factory PutAlbumTrackRequest.fromJson(Map<String, dynamic> json) =>
      _$PutAlbumTrackRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PutAlbumTrackRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
