//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/apply_reference_request.dart';
import 'package:ui/data/generated_api/model/apply_placement_request.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'apply_album_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ApplyAlbumRequest {
  /// Returns a new [ApplyAlbumRequest] instance.
  ApplyAlbumRequest({this.placements, required this.reference});

  @JsonKey(name: r'placements', required: false, includeIfNull: false)
  final List<ApplyPlacementRequest>? placements;

  @JsonKey(name: r'reference', required: true, includeIfNull: false)
  final ApplyReferenceRequest reference;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ApplyAlbumRequest &&
          other.placements == placements &&
          other.reference == reference;

  @override
  int get hashCode =>
      (placements == null ? 0 : placements.hashCode) + reference.hashCode;

  factory ApplyAlbumRequest.fromJson(Map<String, dynamic> json) =>
      _$ApplyAlbumRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ApplyAlbumRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
