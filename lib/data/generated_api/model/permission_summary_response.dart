//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/decision_response.dart';
import 'package:ui/data/generated_api/model/role.dart';
import 'package:ui/data/generated_api/model/grant_body.dart';
import 'package:ui/data/generated_api/model/self_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'permission_summary_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PermissionSummaryResponse {
  /// Returns a new [PermissionSummaryResponse] instance.
  PermissionSummaryResponse({
    required this.links,

    this.decision,

    required this.grants,

    required this.role,

    required this.userId,
  });

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final SelfLinks links;

  @JsonKey(name: r'decision', required: false, includeIfNull: false)
  final DecisionResponse? decision;

  @JsonKey(name: r'grants', required: true, includeIfNull: false)
  final List<GrantBody> grants;

  @JsonKey(
    name: r'role',
    required: true,
    includeIfNull: false,
    unknownEnumValue: Role.unknownDefaultOpenApi,
  )
  final Role role;

  @JsonKey(name: r'user_id', required: true, includeIfNull: false)
  final int userId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PermissionSummaryResponse &&
          other.links == links &&
          other.decision == decision &&
          other.grants == grants &&
          other.role == role &&
          other.userId == userId;

  @override
  int get hashCode =>
      links.hashCode +
      (decision == null ? 0 : decision.hashCode) +
      grants.hashCode +
      role.hashCode +
      userId.hashCode;

  factory PermissionSummaryResponse.fromJson(Map<String, dynamic> json) =>
      _$PermissionSummaryResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PermissionSummaryResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
