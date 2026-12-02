//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/upload_session_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'post_upload_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PostUploadResponse {
  /// Returns a new [PostUploadResponse] instance.
  PostUploadResponse({
    required this.links,

    required this.chunkSize,

    required this.expiresAt,

    required this.uploadId,
  });

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final UploadSessionLinks links;

  // minimum: 0
  @JsonKey(name: r'chunk_size', required: true, includeIfNull: false)
  final int chunkSize;

  @JsonKey(name: r'expires_at', required: true, includeIfNull: false)
  final DateTime expiresAt;

  @JsonKey(name: r'upload_id', required: true, includeIfNull: false)
  final int uploadId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PostUploadResponse &&
          other.links == links &&
          other.chunkSize == chunkSize &&
          other.expiresAt == expiresAt &&
          other.uploadId == uploadId;

  @override
  int get hashCode =>
      links.hashCode +
      chunkSize.hashCode +
      expiresAt.hashCode +
      uploadId.hashCode;

  factory PostUploadResponse.fromJson(Map<String, dynamic> json) =>
      _$PostUploadResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PostUploadResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
