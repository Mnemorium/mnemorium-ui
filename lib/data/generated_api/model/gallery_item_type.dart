//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

/// Kind of the single medium a gallery item references.
enum GalleryItemType {
  @JsonValue(r'image')
  image(r'image'),
  @JsonValue(r'video')
  video(r'video'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const GalleryItemType(this.value);

  final String value;

  @override
  String toString() => value;
}
