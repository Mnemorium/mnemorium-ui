//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/link.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'file_links.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class FileLinks {
  /// Returns a new [FileLinks] instance.
  FileLinks({
    this.audio,

    required this.content,

    this.image,

    required this.owner,

    required this.self,

    this.video,
  });

  @JsonKey(name: r'audio', required: false, includeIfNull: false)
  final Link? audio;

  @JsonKey(name: r'content', required: true, includeIfNull: false)
  final Link content;

  @JsonKey(name: r'image', required: false, includeIfNull: false)
  final Link? image;

  @JsonKey(name: r'owner', required: true, includeIfNull: false)
  final Link owner;

  @JsonKey(name: r'self', required: true, includeIfNull: false)
  final Link self;

  @JsonKey(name: r'video', required: false, includeIfNull: false)
  final Link? video;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FileLinks &&
          other.audio == audio &&
          other.content == content &&
          other.image == image &&
          other.owner == owner &&
          other.self == self &&
          other.video == video;

  @override
  int get hashCode =>
      (audio == null ? 0 : audio.hashCode) +
      content.hashCode +
      (image == null ? 0 : image.hashCode) +
      owner.hashCode +
      self.hashCode +
      (video == null ? 0 : video.hashCode);

  factory FileLinks.fromJson(Map<String, dynamic> json) =>
      _$FileLinksFromJson(json);

  Map<String, dynamic> toJson() => _$FileLinksToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
