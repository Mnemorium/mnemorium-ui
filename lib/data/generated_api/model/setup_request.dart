//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'setup_request.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class SetupRequest {
  /// Returns a new [SetupRequest] instance.
  SetupRequest({this.email, required this.password, required this.token});

  @JsonKey(name: r'email', required: false, includeIfNull: false)
  final String? email;

  @JsonKey(name: r'password', required: true, includeIfNull: false)
  final String password;

  @JsonKey(name: r'token', required: true, includeIfNull: false)
  final String token;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SetupRequest &&
          other.email == email &&
          other.password == password &&
          other.token == token;

  @override
  int get hashCode =>
      (email == null ? 0 : email.hashCode) + password.hashCode + token.hashCode;

  factory SetupRequest.fromJson(Map<String, dynamic> json) =>
      _$SetupRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SetupRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
