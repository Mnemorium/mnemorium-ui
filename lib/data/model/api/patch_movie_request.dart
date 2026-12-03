//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'patch_movie_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PatchMovieRequest {
  /// Returns a new [PatchMovieRequest] instance.
  PatchMovieRequest({
    this.countryOfOrigin,

    this.coverImageId,

    this.genres,

    this.name,

    this.plot,

    this.releaseDate,
  });

  @JsonKey(name: r'country_of_origin', required: false, includeIfNull: false)
  final String? countryOfOrigin;

  @JsonKey(name: r'cover_image_id', required: false, includeIfNull: false)
  final int? coverImageId;

  @JsonKey(name: r'genres', required: false, includeIfNull: false)
  final List<String>? genres;

  @JsonKey(name: r'name', required: false, includeIfNull: false)
  final String? name;

  @JsonKey(name: r'plot', required: false, includeIfNull: false)
  final String? plot;

  @JsonKey(name: r'release_date', required: false, includeIfNull: false)
  final DateTime? releaseDate;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PatchMovieRequest &&
          other.countryOfOrigin == countryOfOrigin &&
          other.coverImageId == coverImageId &&
          other.genres == genres &&
          other.name == name &&
          other.plot == plot &&
          other.releaseDate == releaseDate;

  @override
  int get hashCode =>
      (countryOfOrigin == null ? 0 : countryOfOrigin.hashCode) +
      (coverImageId == null ? 0 : coverImageId.hashCode) +
      (genres == null ? 0 : genres.hashCode) +
      (name == null ? 0 : name.hashCode) +
      (plot == null ? 0 : plot.hashCode) +
      (releaseDate == null ? 0 : releaseDate.hashCode);

  factory PatchMovieRequest.fromJson(Map<String, dynamic> json) =>
      _$PatchMovieRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PatchMovieRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
