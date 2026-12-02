//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/video_provider_request.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'video_apply_reference_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class VideoApplyReferenceRequest {
  /// Returns a new [VideoApplyReferenceRequest] instance.
  VideoApplyReferenceRequest({required this.id, required this.provider});

  @JsonKey(name: r'id', required: true, includeIfNull: false)
  final String id;

  @JsonKey(
    name: r'provider',
    required: true,
    includeIfNull: false,
    unknownEnumValue: VideoProviderRequest.unknownDefaultOpenApi,
  )
  final VideoProviderRequest provider;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VideoApplyReferenceRequest &&
          other.id == id &&
          other.provider == provider;

  @override
  int get hashCode => id.hashCode + provider.hashCode;

  factory VideoApplyReferenceRequest.fromJson(Map<String, dynamic> json) =>
      _$VideoApplyReferenceRequestFromJson(json);

  Map<String, dynamic> toJson() => _$VideoApplyReferenceRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
