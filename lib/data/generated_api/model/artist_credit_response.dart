//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'artist_credit_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ArtistCreditResponse {
  /// Returns a new [ArtistCreditResponse] instance.
  ArtistCreditResponse({this.joinPhrase, required this.name});

  @JsonKey(name: r'join_phrase', required: false, includeIfNull: false)
  final String? joinPhrase;

  @JsonKey(name: r'name', required: true, includeIfNull: false)
  final String name;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ArtistCreditResponse &&
          other.joinPhrase == joinPhrase &&
          other.name == name;

  @override
  int get hashCode =>
      (joinPhrase == null ? 0 : joinPhrase.hashCode) + name.hashCode;

  factory ArtistCreditResponse.fromJson(Map<String, dynamic> json) =>
      _$ArtistCreditResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ArtistCreditResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
