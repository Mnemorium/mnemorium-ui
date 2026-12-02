//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

/// Orientation of an image.
enum Orientation {
  @JsonValue(r'LANDSCAPE')
  LANDSCAPE(r'LANDSCAPE'),
  @JsonValue(r'PORTRAIT')
  PORTRAIT(r'PORTRAIT'),
  @JsonValue(r'SQUARE')
  SQUARE(r'SQUARE'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const Orientation(this.value);

  final String value;

  @override
  String toString() => value;
}
