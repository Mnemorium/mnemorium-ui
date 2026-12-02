//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/music_group_response.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'music_group_embedded.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MusicGroupEmbedded {
  /// Returns a new [MusicGroupEmbedded] instance.
  MusicGroupEmbedded({required this.items});

  @JsonKey(name: r'items', required: true, includeIfNull: false)
  final List<MusicGroupResponse> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MusicGroupEmbedded && other.items == items;

  @override
  int get hashCode => items.hashCode;

  factory MusicGroupEmbedded.fromJson(Map<String, dynamic> json) =>
      _$MusicGroupEmbeddedFromJson(json);

  Map<String, dynamic> toJson() => _$MusicGroupEmbeddedToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
