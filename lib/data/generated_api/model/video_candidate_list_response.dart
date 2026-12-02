//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/self_links.dart';
import 'package:ui/data/generated_api/model/video_candidate_response.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'video_candidate_list_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class VideoCandidateListResponse {
  /// Returns a new [VideoCandidateListResponse] instance.
  VideoCandidateListResponse({
    required this.links,

    required this.available,

    required this.items,
  });

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final SelfLinks links;

  @JsonKey(name: r'available', required: true, includeIfNull: false)
  final bool available;

  @JsonKey(name: r'items', required: true, includeIfNull: false)
  final List<VideoCandidateResponse> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VideoCandidateListResponse &&
          other.links == links &&
          other.available == available &&
          other.items == items;

  @override
  int get hashCode => links.hashCode + available.hashCode + items.hashCode;

  factory VideoCandidateListResponse.fromJson(Map<String, dynamic> json) =>
      _$VideoCandidateListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$VideoCandidateListResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
