//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'reorder_playlist_tracks_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ReorderPlaylistTracksRequest {
  /// Returns a new [ReorderPlaylistTracksRequest] instance.
  ReorderPlaylistTracksRequest({required this.order});

  @JsonKey(name: r'order', required: true, includeIfNull: false)
  final List<int> order;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ReorderPlaylistTracksRequest && other.order == order;

  @override
  int get hashCode => order.hashCode;

  factory ReorderPlaylistTracksRequest.fromJson(Map<String, dynamic> json) =>
      _$ReorderPlaylistTracksRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ReorderPlaylistTracksRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
