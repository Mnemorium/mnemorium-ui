//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'video_reference_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class VideoReferenceResponse {
  /// Returns a new [VideoReferenceResponse] instance.
  VideoReferenceResponse({required this.id, required this.provider});

  @JsonKey(name: r'id', required: true, includeIfNull: false)
  final String id;

  @JsonKey(name: r'provider', required: true, includeIfNull: false)
  final String provider;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VideoReferenceResponse &&
          other.id == id &&
          other.provider == provider;

  @override
  int get hashCode => id.hashCode + provider.hashCode;

  factory VideoReferenceResponse.fromJson(Map<String, dynamic> json) =>
      _$VideoReferenceResponseFromJson(json);

  Map<String, dynamic> toJson() => _$VideoReferenceResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
