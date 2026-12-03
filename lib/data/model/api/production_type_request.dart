//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

/// A production type named by an album create or update body.
enum ProductionTypeRequest {
  @JsonValue(r'COMPILATION')
  COMPILATION(r'COMPILATION'),
  @JsonValue(r'DEMO')
  DEMO(r'DEMO'),
  @JsonValue(r'DJMIX')
  DJMIX(r'DJMIX'),
  @JsonValue(r'LIVE')
  LIVE(r'LIVE'),
  @JsonValue(r'MIXTAPE')
  MIXTAPE(r'MIXTAPE'),
  @JsonValue(r'REMIX')
  REMIX(r'REMIX'),
  @JsonValue(r'SOUNDTRACK')
  SOUNDTRACK(r'SOUNDTRACK'),
  @JsonValue(r'STUDIO')
  STUDIO(r'STUDIO'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const ProductionTypeRequest(this.value);

  final String value;

  @override
  String toString() => value;
}
