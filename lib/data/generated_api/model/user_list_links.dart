//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/link.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_list_links.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class UserListLinks {
  /// Returns a new [UserListLinks] instance.
  UserListLinks({required this.search, required this.self});

  @JsonKey(name: r'search', required: true, includeIfNull: false)
  final Link search;

  @JsonKey(name: r'self', required: true, includeIfNull: false)
  final Link self;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserListLinks && other.search == search && other.self == self;

  @override
  int get hashCode => search.hashCode + self.hashCode;

  factory UserListLinks.fromJson(Map<String, dynamic> json) =>
      _$UserListLinksFromJson(json);

  Map<String, dynamic> toJson() => _$UserListLinksToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
