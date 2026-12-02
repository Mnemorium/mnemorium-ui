//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

/// The video metadata providers the video routes serve (`REQ-API-018`).
enum VideoProviderRequest {
  @JsonValue(r'omdb')
  omdb(r'omdb'),
  @JsonValue(r'tmdb')
  tmdb(r'tmdb'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const VideoProviderRequest(this.value);

  final String value;

  @override
  String toString() => value;
}
