//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

/// The music metadata provider the music routes serve (`REQ-API-018`).
enum MusicProviderRequest {
  @JsonValue(r'musicbrainz')
  musicbrainz(r'musicbrainz'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const MusicProviderRequest(this.value);

  final String value;

  @override
  String toString() => value;
}
