//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/album_summary.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'album_embedded.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class AlbumEmbedded {
  /// Returns a new [AlbumEmbedded] instance.
  AlbumEmbedded({required this.items});

  @JsonKey(name: r'items', required: true, includeIfNull: false)
  final List<AlbumSummary> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is AlbumEmbedded && other.items == items;

  @override
  int get hashCode => items.hashCode;

  factory AlbumEmbedded.fromJson(Map<String, dynamic> json) =>
      _$AlbumEmbeddedFromJson(json);

  Map<String, dynamic> toJson() => _$AlbumEmbeddedToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
