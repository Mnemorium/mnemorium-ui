//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/self_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'token_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class TokenResponse {
  /// Returns a new [TokenResponse] instance.
  TokenResponse({
    required this.links,

    required this.accessToken,

    required this.expiresIn,

    required this.tokenType,
  });

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final SelfLinks links;

  @JsonKey(name: r'access_token', required: true, includeIfNull: false)
  final String accessToken;

  // minimum: 0
  @JsonKey(name: r'expires_in', required: true, includeIfNull: false)
  final int expiresIn;

  @JsonKey(name: r'token_type', required: true, includeIfNull: false)
  final String tokenType;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TokenResponse &&
          other.links == links &&
          other.accessToken == accessToken &&
          other.expiresIn == expiresIn &&
          other.tokenType == tokenType;

  @override
  int get hashCode =>
      links.hashCode +
      accessToken.hashCode +
      expiresIn.hashCode +
      tokenType.hashCode;

  factory TokenResponse.fromJson(Map<String, dynamic> json) =>
      _$TokenResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TokenResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
