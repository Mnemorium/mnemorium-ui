//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/link.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'music_group_list_links.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MusicGroupListLinks {
  /// Returns a new [MusicGroupListLinks] instance.
  MusicGroupListLinks({
    this.next,

    this.prev,

    required this.search,

    required this.self,
  });

  @JsonKey(name: r'next', required: false, includeIfNull: false)
  final Link? next;

  @JsonKey(name: r'prev', required: false, includeIfNull: false)
  final Link? prev;

  @JsonKey(name: r'search', required: true, includeIfNull: false)
  final Link search;

  @JsonKey(name: r'self', required: true, includeIfNull: false)
  final Link self;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MusicGroupListLinks &&
          other.next == next &&
          other.prev == prev &&
          other.search == search &&
          other.self == self;

  @override
  int get hashCode =>
      (next == null ? 0 : next.hashCode) +
      (prev == null ? 0 : prev.hashCode) +
      search.hashCode +
      self.hashCode;

  factory MusicGroupListLinks.fromJson(Map<String, dynamic> json) =>
      _$MusicGroupListLinksFromJson(json);

  Map<String, dynamic> toJson() => _$MusicGroupListLinksToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
