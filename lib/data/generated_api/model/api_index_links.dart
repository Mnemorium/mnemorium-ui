//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:ui/data/generated_api/model/link.dart';
import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:json_annotation/json_annotation.dart';

part 'api_index_links.g.dart';

@CopyWith()
@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class ApiIndexLinks {
  /// Returns a new [ApiIndexLinks] instance.
  ApiIndexLinks({
    required this.credential,

    required this.currentUser,

    required this.file,

    required this.gallery,

    required this.health,

    required this.login,

    required this.movie,

    required this.musicAlbum,

    required this.musicGroup,

    required this.permission,

    required this.playlist,

    required this.register,

    required this.self,

    required this.series,

    required this.setup,

    required this.token,

    required this.upload,

    required this.user,
  });

  @JsonKey(name: r'credential', required: true, includeIfNull: false)
  final Link credential;

  @JsonKey(name: r'current_user', required: true, includeIfNull: false)
  final Link currentUser;

  @JsonKey(name: r'file', required: true, includeIfNull: false)
  final Link file;

  @JsonKey(name: r'gallery', required: true, includeIfNull: false)
  final Link gallery;

  @JsonKey(name: r'health', required: true, includeIfNull: false)
  final Link health;

  @JsonKey(name: r'login', required: true, includeIfNull: false)
  final Link login;

  @JsonKey(name: r'movie', required: true, includeIfNull: false)
  final Link movie;

  @JsonKey(name: r'music_album', required: true, includeIfNull: false)
  final Link musicAlbum;

  @JsonKey(name: r'music_group', required: true, includeIfNull: false)
  final Link musicGroup;

  @JsonKey(name: r'permission', required: true, includeIfNull: false)
  final Link permission;

  @JsonKey(name: r'playlist', required: true, includeIfNull: false)
  final Link playlist;

  @JsonKey(name: r'register', required: true, includeIfNull: false)
  final Link register;

  @JsonKey(name: r'self', required: true, includeIfNull: false)
  final Link self;

  @JsonKey(name: r'series', required: true, includeIfNull: false)
  final Link series;

  @JsonKey(name: r'setup', required: true, includeIfNull: false)
  final Link setup;

  @JsonKey(name: r'token', required: true, includeIfNull: false)
  final Link token;

  @JsonKey(name: r'upload', required: true, includeIfNull: false)
  final Link upload;

  @JsonKey(name: r'user', required: true, includeIfNull: false)
  final Link user;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ApiIndexLinks &&
          other.credential == credential &&
          other.currentUser == currentUser &&
          other.file == file &&
          other.gallery == gallery &&
          other.health == health &&
          other.login == login &&
          other.movie == movie &&
          other.musicAlbum == musicAlbum &&
          other.musicGroup == musicGroup &&
          other.permission == permission &&
          other.playlist == playlist &&
          other.register == register &&
          other.self == self &&
          other.series == series &&
          other.setup == setup &&
          other.token == token &&
          other.upload == upload &&
          other.user == user;

  @override
  int get hashCode =>
      credential.hashCode +
      currentUser.hashCode +
      file.hashCode +
      gallery.hashCode +
      health.hashCode +
      login.hashCode +
      movie.hashCode +
      musicAlbum.hashCode +
      musicGroup.hashCode +
      permission.hashCode +
      playlist.hashCode +
      register.hashCode +
      self.hashCode +
      series.hashCode +
      setup.hashCode +
      token.hashCode +
      upload.hashCode +
      user.hashCode;

  factory ApiIndexLinks.fromJson(Map<String, dynamic> json) =>
      _$ApiIndexLinksFromJson(json);

  Map<String, dynamic> toJson() => _$ApiIndexLinksToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }
}
