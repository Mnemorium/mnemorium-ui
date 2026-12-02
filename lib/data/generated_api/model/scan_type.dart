//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

/// Scan type of a video stream.
enum ScanType {
  @JsonValue(r'INTERLACED')
  INTERLACED(r'INTERLACED'),
  @JsonValue(r'MBAFF')
  MBAFF(r'MBAFF'),
  @JsonValue(r'PAFF')
  PAFF(r'PAFF'),
  @JsonValue(r'PROGRESSIVE')
  PROGRESSIVE(r'PROGRESSIVE'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const ScanType(this.value);

  final String value;

  @override
  String toString() => value;
}
