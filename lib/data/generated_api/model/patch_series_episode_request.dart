//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'patch_series_episode_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PatchSeriesEpisodeRequest {
  /// Returns a new [PatchSeriesEpisodeRequest] instance.
  PatchSeriesEpisodeRequest({this.airDate, this.name, this.plot});

  @JsonKey(name: r'air_date', required: false, includeIfNull: false)
  final DateTime? airDate;

  @JsonKey(name: r'name', required: false, includeIfNull: false)
  final String? name;

  @JsonKey(name: r'plot', required: false, includeIfNull: false)
  final String? plot;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PatchSeriesEpisodeRequest &&
          other.airDate == airDate &&
          other.name == name &&
          other.plot == plot;

  @override
  int get hashCode =>
      (airDate == null ? 0 : airDate.hashCode) +
      (name == null ? 0 : name.hashCode) +
      (plot == null ? 0 : plot.hashCode);

  factory PatchSeriesEpisodeRequest.fromJson(Map<String, dynamic> json) =>
      _$PatchSeriesEpisodeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PatchSeriesEpisodeRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
