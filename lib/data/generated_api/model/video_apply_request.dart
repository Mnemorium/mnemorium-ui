//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/video_apply_reference_request.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'video_apply_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class VideoApplyRequest {
  /// Returns a new [VideoApplyRequest] instance.
  VideoApplyRequest({required this.reference});

  @JsonKey(name: r'reference', required: true, includeIfNull: false)
  final VideoApplyReferenceRequest reference;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VideoApplyRequest && other.reference == reference;

  @override
  int get hashCode => reference.hashCode;

  factory VideoApplyRequest.fromJson(Map<String, dynamic> json) =>
      _$VideoApplyRequestFromJson(json);

  Map<String, dynamic> toJson() => _$VideoApplyRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
