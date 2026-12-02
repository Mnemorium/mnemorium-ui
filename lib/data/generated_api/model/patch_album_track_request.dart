//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'patch_album_track_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PatchAlbumTrackRequest {
  /// Returns a new [PatchAlbumTrackRequest] instance.
  PatchAlbumTrackRequest({this.isrcCode, this.name});

  @JsonKey(name: r'isrc_code', required: false, includeIfNull: false)
  final String? isrcCode;

  @JsonKey(name: r'name', required: false, includeIfNull: false)
  final String? name;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PatchAlbumTrackRequest &&
          other.isrcCode == isrcCode &&
          other.name == name;

  @override
  int get hashCode =>
      (isrcCode == null ? 0 : isrcCode.hashCode) +
      (name == null ? 0 : name.hashCode);

  factory PatchAlbumTrackRequest.fromJson(Map<String, dynamic> json) =>
      _$PatchAlbumTrackRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PatchAlbumTrackRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
