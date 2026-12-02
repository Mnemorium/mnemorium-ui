//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/role.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'patch_user_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PatchUserRequest {
  /// Returns a new [PatchUserRequest] instance.
  PatchUserRequest({this.email, this.role, this.username});

  @JsonKey(name: r'email', required: false, includeIfNull: false)
  final String? email;

  @JsonKey(
    name: r'role',
    required: false,
    includeIfNull: false,
    unknownEnumValue: Role.unknownDefaultOpenApi,
  )
  final Role? role;

  @JsonKey(name: r'username', required: false, includeIfNull: false)
  final String? username;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PatchUserRequest &&
          other.email == email &&
          other.role == role &&
          other.username == username;

  @override
  int get hashCode =>
      (email == null ? 0 : email.hashCode) +
      (role == null ? 0 : role.hashCode) +
      (username == null ? 0 : username.hashCode);

  factory PatchUserRequest.fromJson(Map<String, dynamic> json) =>
      _$PatchUserRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PatchUserRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
