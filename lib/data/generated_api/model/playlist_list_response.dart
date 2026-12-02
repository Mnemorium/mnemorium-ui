//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/playlist_response.dart';
import 'package:ui/data/generated_api/model/playlist_list_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'playlist_list_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PlaylistListResponse {
  /// Returns a new [PlaylistListResponse] instance.
  PlaylistListResponse({required this.links, required this.items});

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final PlaylistListLinks links;

  @JsonKey(name: r'items', required: true, includeIfNull: false)
  final List<PlaylistResponse> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlaylistListResponse &&
          other.links == links &&
          other.items == items;

  @override
  int get hashCode => links.hashCode + items.hashCode;

  factory PlaylistListResponse.fromJson(Map<String, dynamic> json) =>
      _$PlaylistListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PlaylistListResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
