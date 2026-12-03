//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

/// Wire vocabulary of a resource kind (`REQ-API-018`).
enum ResourceKindWire {
  @JsonValue(r'AUDIO')
  AUDIO(r'AUDIO'),
  @JsonValue(r'CATALOGUE')
  CATALOGUE(r'CATALOGUE'),
  @JsonValue(r'EPISODE')
  EPISODE(r'EPISODE'),
  @JsonValue(r'FILE')
  FILE(r'FILE'),
  @JsonValue(r'GALLERY')
  GALLERY(r'GALLERY'),
  @JsonValue(r'GALLERY_COLLECTION')
  GALLERY_COLLECTION(r'GALLERY_COLLECTION'),
  @JsonValue(r'GALLERY_ITEM')
  GALLERY_ITEM(r'GALLERY_ITEM'),
  @JsonValue(r'IMAGE')
  IMAGE(r'IMAGE'),
  @JsonValue(r'INSTANCE')
  INSTANCE(r'INSTANCE'),
  @JsonValue(r'LIBRARY')
  LIBRARY(r'LIBRARY'),
  @JsonValue(r'MOVIE')
  MOVIE(r'MOVIE'),
  @JsonValue(r'MUSIC_ALBUM')
  MUSIC_ALBUM(r'MUSIC_ALBUM'),
  @JsonValue(r'MUSIC_GROUP')
  MUSIC_GROUP(r'MUSIC_GROUP'),
  @JsonValue(r'MUSIC_MEDIUM')
  MUSIC_MEDIUM(r'MUSIC_MEDIUM'),
  @JsonValue(r'MUSIC_PLAYLIST')
  MUSIC_PLAYLIST(r'MUSIC_PLAYLIST'),
  @JsonValue(r'MUSIC_RECORDING')
  MUSIC_RECORDING(r'MUSIC_RECORDING'),
  @JsonValue(r'PLAYLIST_COLLECTION')
  PLAYLIST_COLLECTION(r'PLAYLIST_COLLECTION'),
  @JsonValue(r'SEASON')
  SEASON(r'SEASON'),
  @JsonValue(r'SERIES')
  SERIES(r'SERIES'),
  @JsonValue(r'UPLOAD')
  UPLOAD(r'UPLOAD'),
  @JsonValue(r'UPLOAD_COLLECTION')
  UPLOAD_COLLECTION(r'UPLOAD_COLLECTION'),
  @JsonValue(r'USER')
  USER(r'USER'),
  @JsonValue(r'USER_COLLECTION')
  USER_COLLECTION(r'USER_COLLECTION'),
  @JsonValue(r'VIDEO')
  VIDEO(r'VIDEO'),
  @JsonValue(r'unknown_default_open_api')
  unknownDefaultOpenApi(r'unknown_default_open_api');

  const ResourceKindWire(this.value);

  final String value;

  @override
  String toString() => value;
}
