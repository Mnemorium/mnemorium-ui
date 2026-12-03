//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'patch_credential_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class PatchCredentialRequest {
  /// Returns a new [PatchCredentialRequest] instance.
  PatchCredentialRequest({required this.password});

  @JsonKey(name: r'password', required: true, includeIfNull: false)
  final String password;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PatchCredentialRequest && other.password == password;

  @override
  int get hashCode => password.hashCode;

  factory PatchCredentialRequest.fromJson(Map<String, dynamic> json) =>
      _$PatchCredentialRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PatchCredentialRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
