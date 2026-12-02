//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/user_list_links.dart';
import 'package:ui/data/generated_api/model/get_user_response.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_user_list_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class GetUserListResponse {
  /// Returns a new [GetUserListResponse] instance.
  GetUserListResponse({required this.links, required this.items});

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final UserListLinks links;

  @JsonKey(name: r'items', required: true, includeIfNull: false)
  final List<GetUserResponse> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GetUserListResponse &&
          other.links == links &&
          other.items == items;

  @override
  int get hashCode => links.hashCode + items.hashCode;

  factory GetUserListResponse.fromJson(Map<String, dynamic> json) =>
      _$GetUserListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GetUserListResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
