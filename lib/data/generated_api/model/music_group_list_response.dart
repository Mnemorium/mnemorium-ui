//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/music_group_list_links.dart';
import 'package:ui/data/generated_api/model/music_group_embedded.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'music_group_list_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MusicGroupListResponse {
  /// Returns a new [MusicGroupListResponse] instance.
  MusicGroupListResponse({required this.embedded, required this.links});

  @JsonKey(name: r'_embedded', required: true, includeIfNull: false)
  final MusicGroupEmbedded embedded;

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final MusicGroupListLinks links;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MusicGroupListResponse &&
          other.embedded == embedded &&
          other.links == links;

  @override
  int get hashCode => embedded.hashCode + links.hashCode;

  factory MusicGroupListResponse.fromJson(Map<String, dynamic> json) =>
      _$MusicGroupListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MusicGroupListResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
