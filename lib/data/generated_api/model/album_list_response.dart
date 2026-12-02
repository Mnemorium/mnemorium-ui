//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/album_embedded.dart';
import 'package:ui/data/generated_api/model/album_list_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'album_list_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AlbumListResponse {
  /// Returns a new [AlbumListResponse] instance.
  AlbumListResponse({required this.embedded, required this.links});

  @JsonKey(name: r'_embedded', required: true, includeIfNull: false)
  final AlbumEmbedded embedded;

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final AlbumListLinks links;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AlbumListResponse &&
          other.embedded == embedded &&
          other.links == links;

  @override
  int get hashCode => embedded.hashCode + links.hashCode;

  factory AlbumListResponse.fromJson(Map<String, dynamic> json) =>
      _$AlbumListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AlbumListResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
