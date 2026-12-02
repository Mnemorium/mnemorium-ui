//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/visibility_wire.dart';
import 'package:ui/data/generated_api/model/resource_body.dart';
import 'package:ui/data/generated_api/model/grant_body.dart';
import 'package:ui/data/generated_api/model/self_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'resource_permission_body.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ResourcePermissionBody {
  /// Returns a new [ResourcePermissionBody] instance.
  ResourcePermissionBody({
    required this.links,

    required this.address,

    required this.grants,

    this.ownerId,

    required this.visibility,
  });

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final SelfLinks links;

  @JsonKey(name: r'address', required: true, includeIfNull: false)
  final ResourceBody address;

  @JsonKey(name: r'grants', required: true, includeIfNull: false)
  final List<GrantBody> grants;

  @JsonKey(name: r'owner_id', required: false, includeIfNull: false)
  final int? ownerId;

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
      other is ResourcePermissionBody &&
          other.links == links &&
          other.address == address &&
          other.grants == grants &&
          other.ownerId == ownerId &&
          other.visibility == visibility;

  @override
  int get hashCode =>
      links.hashCode +
      address.hashCode +
      grants.hashCode +
      (ownerId == null ? 0 : ownerId.hashCode) +
      visibility.hashCode;

  factory ResourcePermissionBody.fromJson(Map<String, dynamic> json) =>
      _$ResourcePermissionBodyFromJson(json);

  Map<String, dynamic> toJson() => _$ResourcePermissionBodyToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
