//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/video_metadata_response.dart';
import 'package:ui/data/generated_api/model/self_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'video_metadata_document_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class VideoMetadataDocumentResponse {
  /// Returns a new [VideoMetadataDocumentResponse] instance.
  VideoMetadataDocumentResponse({
    required this.links,

    required this.available,

    this.metadata,
  });

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final SelfLinks links;

  @JsonKey(name: r'available', required: true, includeIfNull: false)
  final bool available;

  @JsonKey(name: r'metadata', required: false, includeIfNull: false)
  final VideoMetadataResponse? metadata;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VideoMetadataDocumentResponse &&
          other.links == links &&
          other.available == available &&
          other.metadata == metadata;

  @override
  int get hashCode =>
      links.hashCode +
      available.hashCode +
      (metadata == null ? 0 : metadata.hashCode);

  factory VideoMetadataDocumentResponse.fromJson(Map<String, dynamic> json) =>
      _$VideoMetadataDocumentResponseFromJson(json);

  Map<String, dynamic> toJson() => _$VideoMetadataDocumentResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
