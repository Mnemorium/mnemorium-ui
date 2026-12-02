//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/visibility_wire.dart';
import 'package:ui/data/generated_api/model/resource_body.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'decision_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class DecisionResponse {
  /// Returns a new [DecisionResponse] instance.
  DecisionResponse({
    required this.allowed,

    required this.authPath,

    this.deniedBy,

    required this.matched,

    required this.reason,

    required this.visibility,
  });

  @JsonKey(name: r'allowed', required: true, includeIfNull: false)
  final bool allowed;

  @JsonKey(name: r'auth_path', required: true, includeIfNull: false)
  final List<ResourceBody> authPath;

  @JsonKey(name: r'denied_by', required: false, includeIfNull: false)
  final int? deniedBy;

  @JsonKey(name: r'matched', required: true, includeIfNull: false)
  final List<int> matched;

  @JsonKey(name: r'reason', required: true, includeIfNull: false)
  final String reason;

  @JsonKey(
    name: r'visibility',
    required: true,
    includeIfNull: false,
    unknownEnumValue: VisibilityWire.unknownDefaultOpenApi,
  )
  final VisibilityWire visibility;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DecisionResponse &&
          other.allowed == allowed &&
          other.authPath == authPath &&
          other.deniedBy == deniedBy &&
          other.matched == matched &&
          other.reason == reason &&
          other.visibility == visibility;

  @override
  int get hashCode =>
      allowed.hashCode +
      authPath.hashCode +
      (deniedBy == null ? 0 : deniedBy.hashCode) +
      matched.hashCode +
      reason.hashCode +
      visibility.hashCode;

  factory DecisionResponse.fromJson(Map<String, dynamic> json) =>
      _$DecisionResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DecisionResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
