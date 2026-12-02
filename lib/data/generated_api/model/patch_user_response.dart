//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/role.dart';
import 'package:ui/data/generated_api/model/self_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'patch_user_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PatchUserResponse {
  /// Returns a new [PatchUserResponse] instance.
  PatchUserResponse({
    required this.links,

    this.email,

    required this.id,

    required this.role,

    required this.username,
  });

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final SelfLinks links;

  @JsonKey(name: r'email', required: false, includeIfNull: false)
  final String? email;

  @JsonKey(name: r'id', required: true, includeIfNull: false)
  final int id;

  @JsonKey(
    name: r'role',
    required: true,
    includeIfNull: false,
    unknownEnumValue: Role.unknownDefaultOpenApi,
  )
  final Role role;

  @JsonKey(name: r'username', required: true, includeIfNull: false)
  final String username;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PatchUserResponse &&
          other.links == links &&
          other.email == email &&
          other.id == id &&
          other.role == role &&
          other.username == username;

  @override
  int get hashCode =>
      links.hashCode +
      (email == null ? 0 : email.hashCode) +
      id.hashCode +
      role.hashCode +
      username.hashCode;

  factory PatchUserResponse.fromJson(Map<String, dynamic> json) =>
      _$PatchUserResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PatchUserResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
