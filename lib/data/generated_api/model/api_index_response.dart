//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/api_index_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'api_index_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ApiIndexResponse {
  /// Returns a new [ApiIndexResponse] instance.
  ApiIndexResponse({required this.links});

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final ApiIndexLinks links;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ApiIndexResponse && other.links == links;

  @override
  int get hashCode => links.hashCode;

  factory ApiIndexResponse.fromJson(Map<String, dynamic> json) =>
      _$ApiIndexResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ApiIndexResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
