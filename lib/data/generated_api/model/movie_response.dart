//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/video_response.dart';
import 'package:ui/data/generated_api/model/movie_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'movie_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MovieResponse {
  /// Returns a new [MovieResponse] instance.
  MovieResponse({
    required this.links,

    this.countryOfOrigin,

    this.coverImageId,

    required this.genres,

    required this.id,

    required this.name,

    required this.plot,

    this.releaseDate,

    required this.video,
  });

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final MovieLinks links;

  @JsonKey(name: r'country_of_origin', required: false, includeIfNull: false)
  final String? countryOfOrigin;

  @JsonKey(name: r'cover_image_id', required: false, includeIfNull: false)
  final int? coverImageId;

  @JsonKey(name: r'genres', required: true, includeIfNull: false)
  final List<String> genres;

  @JsonKey(name: r'id', required: true, includeIfNull: false)
  final int id;

  @JsonKey(name: r'name', required: true, includeIfNull: false)
  final String name;

  @JsonKey(name: r'plot', required: true, includeIfNull: false)
  final String plot;

  @JsonKey(name: r'release_date', required: false, includeIfNull: false)
  final DateTime? releaseDate;

  @JsonKey(name: r'video', required: true, includeIfNull: false)
  final VideoResponse video;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MovieResponse &&
          other.links == links &&
          other.countryOfOrigin == countryOfOrigin &&
          other.coverImageId == coverImageId &&
          other.genres == genres &&
          other.id == id &&
          other.name == name &&
          other.plot == plot &&
          other.releaseDate == releaseDate &&
          other.video == video;

  @override
  int get hashCode =>
      links.hashCode +
      (countryOfOrigin == null ? 0 : countryOfOrigin.hashCode) +
      (coverImageId == null ? 0 : coverImageId.hashCode) +
      genres.hashCode +
      id.hashCode +
      name.hashCode +
      plot.hashCode +
      (releaseDate == null ? 0 : releaseDate.hashCode) +
      video.hashCode;

  factory MovieResponse.fromJson(Map<String, dynamic> json) =>
      _$MovieResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MovieResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
