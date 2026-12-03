//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'post_movie_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PostMovieRequest {
  /// Returns a new [PostMovieRequest] instance.
  PostMovieRequest({
    this.countryOfOrigin,

    this.coverImageId,

    this.genres,

    required this.name,

    this.plot,

    this.releaseDate,

    required this.videoId,
  });

  @JsonKey(name: r'country_of_origin', required: false, includeIfNull: false)
  final String? countryOfOrigin;

  @JsonKey(name: r'cover_image_id', required: false, includeIfNull: false)
  final int? coverImageId;

  @JsonKey(name: r'genres', required: false, includeIfNull: false)
  final List<String>? genres;

  @JsonKey(name: r'name', required: true, includeIfNull: false)
  final String name;

  @JsonKey(name: r'plot', required: false, includeIfNull: false)
  final String? plot;

  @JsonKey(name: r'release_date', required: false, includeIfNull: false)
  final DateTime? releaseDate;

  @JsonKey(name: r'video_id', required: true, includeIfNull: false)
  final int videoId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PostMovieRequest &&
          other.countryOfOrigin == countryOfOrigin &&
          other.coverImageId == coverImageId &&
          other.genres == genres &&
          other.name == name &&
          other.plot == plot &&
          other.releaseDate == releaseDate &&
          other.videoId == videoId;

  @override
  int get hashCode =>
      (countryOfOrigin == null ? 0 : countryOfOrigin.hashCode) +
      (coverImageId == null ? 0 : coverImageId.hashCode) +
      (genres == null ? 0 : genres.hashCode) +
      name.hashCode +
      (plot == null ? 0 : plot.hashCode) +
      (releaseDate == null ? 0 : releaseDate.hashCode) +
      videoId.hashCode;

  factory PostMovieRequest.fromJson(Map<String, dynamic> json) =>
      _$PostMovieRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PostMovieRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
