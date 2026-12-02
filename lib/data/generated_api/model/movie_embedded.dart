//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/movie_summary.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'movie_embedded.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MovieEmbedded {
  /// Returns a new [MovieEmbedded] instance.
  MovieEmbedded({required this.items});

  @JsonKey(name: r'items', required: true, includeIfNull: false)
  final List<MovieSummary> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is MovieEmbedded && other.items == items;

  @override
  int get hashCode => items.hashCode;

  factory MovieEmbedded.fromJson(Map<String, dynamic> json) =>
      _$MovieEmbeddedFromJson(json);

  Map<String, dynamic> toJson() => _$MovieEmbeddedToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
