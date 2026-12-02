//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/link.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'movie_links.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MovieLinks {
  /// Returns a new [MovieLinks] instance.
  MovieLinks({this.cover, required this.self});

  @JsonKey(name: r'cover', required: false, includeIfNull: false)
  final Link? cover;

  @JsonKey(name: r'self', required: true, includeIfNull: false)
  final Link self;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MovieLinks && other.cover == cover && other.self == self;

  @override
  int get hashCode => (cover == null ? 0 : cover.hashCode) + self.hashCode;

  factory MovieLinks.fromJson(Map<String, dynamic> json) =>
      _$MovieLinksFromJson(json);

  Map<String, dynamic> toJson() => _$MovieLinksToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
