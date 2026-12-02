//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/orientation.dart';
import 'package:ui/data/generated_api/model/image_links.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'image_response.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ImageResponse {
  /// Returns a new [ImageResponse] instance.
  ImageResponse({
    required this.links,

    required this.createdDate,

    required this.fileId,

    required this.heightPx,

    required this.id,

    required this.name,

    required this.orientation,

    required this.widthPx,
  });

  @JsonKey(name: r'_links', required: true, includeIfNull: false)
  final ImageLinks links;

  @JsonKey(name: r'created_date', required: true, includeIfNull: false)
  final DateTime createdDate;

  @JsonKey(name: r'file_id', required: true, includeIfNull: false)
  final int fileId;

  @JsonKey(name: r'height_px', required: true, includeIfNull: false)
  final int heightPx;

  @JsonKey(name: r'id', required: true, includeIfNull: false)
  final int id;

  @JsonKey(name: r'name', required: true, includeIfNull: false)
  final String name;

  @JsonKey(
    name: r'orientation',
    required: true,
    includeIfNull: false,
    unknownEnumValue: Orientation.unknownDefaultOpenApi,
  )
  final Orientation orientation;

  @JsonKey(name: r'width_px', required: true, includeIfNull: false)
  final int widthPx;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImageResponse &&
          other.links == links &&
          other.createdDate == createdDate &&
          other.fileId == fileId &&
          other.heightPx == heightPx &&
          other.id == id &&
          other.name == name &&
          other.orientation == orientation &&
          other.widthPx == widthPx;

  @override
  int get hashCode =>
      links.hashCode +
      createdDate.hashCode +
      fileId.hashCode +
      heightPx.hashCode +
      id.hashCode +
      name.hashCode +
      orientation.hashCode +
      widthPx.hashCode;

  factory ImageResponse.fromJson(Map<String, dynamic> json) =>
      _$ImageResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ImageResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
