//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/episode_response.dart';
import 'package:ui/data/generated_api/model/self_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'episode_list_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class EpisodeListResponse {
  /// Returns a new [EpisodeListResponse] instance.
  EpisodeListResponse({required this.links, required this.items});

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final SelfLinks links;

  @JsonKey(name: r'items', required: true, includeIfNull: false)
  final List<EpisodeResponse> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EpisodeListResponse &&
          other.links == links &&
          other.items == items;

  @override
  int get hashCode => links.hashCode + items.hashCode;

  factory EpisodeListResponse.fromJson(Map<String, dynamic> json) =>
      _$EpisodeListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$EpisodeListResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
