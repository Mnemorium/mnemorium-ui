//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/file_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'file_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class FileResponse {
  /// Returns a new [FileResponse] instance.
  FileResponse({
    required this.links,

    required this.id,

    required this.isPublic,

    required this.mimeType,

    required this.modifiedAt,

    required this.origin,

    required this.path,

    required this.sizeBytes,

    required this.uploadedDate,
  });

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final FileLinks links;

  @JsonKey(name: r'id', required: true, includeIfNull: false)
  final int id;

  @JsonKey(name: r'is_public', required: true, includeIfNull: false)
  final bool isPublic;

  @JsonKey(name: r'mime_type', required: true, includeIfNull: false)
  final String mimeType;

  @JsonKey(name: r'modified_at', required: true, includeIfNull: false)
  final DateTime modifiedAt;

  @JsonKey(name: r'origin', required: true, includeIfNull: false)
  final String origin;

  @JsonKey(name: r'path', required: true, includeIfNull: false)
  final String path;

  @JsonKey(name: r'size_bytes', required: true, includeIfNull: false)
  final int sizeBytes;

  @JsonKey(name: r'uploaded_date', required: true, includeIfNull: false)
  final DateTime uploadedDate;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FileResponse &&
          other.links == links &&
          other.id == id &&
          other.isPublic == isPublic &&
          other.mimeType == mimeType &&
          other.modifiedAt == modifiedAt &&
          other.origin == origin &&
          other.path == path &&
          other.sizeBytes == sizeBytes &&
          other.uploadedDate == uploadedDate;

  @override
  int get hashCode =>
      links.hashCode +
      id.hashCode +
      isPublic.hashCode +
      mimeType.hashCode +
      modifiedAt.hashCode +
      origin.hashCode +
      path.hashCode +
      sizeBytes.hashCode +
      uploadedDate.hashCode;

  factory FileResponse.fromJson(Map<String, dynamic> json) =>
      _$FileResponseFromJson(json);

  Map<String, dynamic> toJson() => _$FileResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
