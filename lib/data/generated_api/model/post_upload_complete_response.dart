//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/upload_complete_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'post_upload_complete_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PostUploadCompleteResponse {
  /// Returns a new [PostUploadCompleteResponse] instance.
  PostUploadCompleteResponse({required this.links, required this.isFinished});

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final UploadCompleteLinks links;

  @JsonKey(name: r'is_finished', required: true, includeIfNull: false)
  final bool isFinished;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PostUploadCompleteResponse &&
          other.links == links &&
          other.isFinished == isFinished;

  @override
  int get hashCode => links.hashCode + isFinished.hashCode;

  factory PostUploadCompleteResponse.fromJson(Map<String, dynamic> json) =>
      _$PostUploadCompleteResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PostUploadCompleteResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
