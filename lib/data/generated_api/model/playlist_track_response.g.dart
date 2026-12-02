// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'playlist_track_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PlaylistTrackResponseCWProxy {
  PlaylistTrackResponse links(PlaylistTrackLinks links);

  PlaylistTrackResponse fileId(int fileId);

  PlaylistTrackResponse id(int id);

  PlaylistTrackResponse isrcCode(String? isrcCode);

  PlaylistTrackResponse name(String? name);

  PlaylistTrackResponse recordingId(int recordingId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PlaylistTrackResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PlaylistTrackResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  PlaylistTrackResponse call({
    PlaylistTrackLinks links,
    int fileId,
    int id,
    String? isrcCode,
    String? name,
    int recordingId,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPlaylistTrackResponse.copyWith(...)` or call `instanceOfPlaylistTrackResponse.copyWith.fieldName(value)` for a single field.
class _$PlaylistTrackResponseCWProxyImpl
    implements _$PlaylistTrackResponseCWProxy {
  const _$PlaylistTrackResponseCWProxyImpl(this._value);

  final PlaylistTrackResponse _value;

  @override
  PlaylistTrackResponse links(PlaylistTrackLinks links) => call(links: links);

  @override
  PlaylistTrackResponse fileId(int fileId) => call(fileId: fileId);

  @override
  PlaylistTrackResponse id(int id) => call(id: id);

  @override
  PlaylistTrackResponse isrcCode(String? isrcCode) => call(isrcCode: isrcCode);

  @override
  PlaylistTrackResponse name(String? name) => call(name: name);

  @override
  PlaylistTrackResponse recordingId(int recordingId) =>
      call(recordingId: recordingId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PlaylistTrackResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PlaylistTrackResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PlaylistTrackResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? fileId = const $CopyWithPlaceholder(),
    Object? id = const $CopyWithPlaceholder(),
    Object? isrcCode = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? recordingId = const $CopyWithPlaceholder(),
  }) {
    return PlaylistTrackResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as PlaylistTrackLinks,
      fileId: fileId == const $CopyWithPlaceholder() || fileId == null
          ? _value.fileId
          // ignore: cast_nullable_to_non_nullable
          : fileId as int,
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int,
      isrcCode: isrcCode == const $CopyWithPlaceholder()
          ? _value.isrcCode
          // ignore: cast_nullable_to_non_nullable
          : isrcCode as String?,
      name: name == const $CopyWithPlaceholder()
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String?,
      recordingId:
          recordingId == const $CopyWithPlaceholder() || recordingId == null
          ? _value.recordingId
          // ignore: cast_nullable_to_non_nullable
          : recordingId as int,
    );
  }
}

extension $PlaylistTrackResponseCopyWith on PlaylistTrackResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPlaylistTrackResponse.copyWith(...)` or `instanceOfPlaylistTrackResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PlaylistTrackResponseCWProxy get copyWith =>
      _$PlaylistTrackResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlaylistTrackResponse _$PlaylistTrackResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'PlaylistTrackResponse',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const ['_links', 'file_id', 'id', 'recording_id'],
    );
    final val = PlaylistTrackResponse(
      links: $checkedConvert(
        '_links',
        (v) => PlaylistTrackLinks.fromJson(v as Map<String, dynamic>),
      ),
      fileId: $checkedConvert('file_id', (v) => (v as num).toInt()),
      id: $checkedConvert('id', (v) => (v as num).toInt()),
      isrcCode: $checkedConvert('isrc_code', (v) => v as String?),
      name: $checkedConvert('name', (v) => v as String?),
      recordingId: $checkedConvert('recording_id', (v) => (v as num).toInt()),
    );
    return val;
  },
  fieldKeyMap: const {
    'links': '_links',
    'fileId': 'file_id',
    'isrcCode': 'isrc_code',
    'recordingId': 'recording_id',
  },
);

Map<String, dynamic> _$PlaylistTrackResponseToJson(
  PlaylistTrackResponse instance,
) => <String, dynamic>{
  '_links': instance.links.toJson(),
  'file_id': instance.fileId,
  'id': instance.id,
  'isrc_code': ?instance.isrcCode,
  'name': ?instance.name,
  'recording_id': instance.recordingId,
};
