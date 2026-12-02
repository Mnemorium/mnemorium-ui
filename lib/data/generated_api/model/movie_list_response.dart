//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/movie_list_links.dart';
import 'package:ui/data/generated_api/model/movie_embedded.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'movie_list_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MovieListResponse {
  /// Returns a new [MovieListResponse] instance.
  MovieListResponse({required this.embedded, required this.links});

  @JsonKey(name: r'_embedded', required: true, includeIfNull: false)
  final MovieEmbedded embedded;

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final MovieListLinks links;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MovieListResponse &&
          other.embedded == embedded &&
          other.links == links;

  @override
  int get hashCode => embedded.hashCode + links.hashCode;

  factory MovieListResponse.fromJson(Map<String, dynamic> json) =>
      _$MovieListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MovieListResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
