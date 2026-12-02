// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'track_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$TrackResponseCWProxy {
  TrackResponse links(TrackLinks links);

  TrackResponse albumId(int albumId);

  TrackResponse fileId(int fileId);

  TrackResponse id(int id);

  TrackResponse isrcCode(String? isrcCode);

  TrackResponse mediumIndex(int mediumIndex);

  TrackResponse name(String? name);

  TrackResponse recordingId(int recordingId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `TrackResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// TrackResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  TrackResponse call({
    TrackLinks links,
    int albumId,
    int fileId,
    int id,
    String? isrcCode,
    int mediumIndex,
    String? name,
    int recordingId,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfTrackResponse.copyWith(...)` or call `instanceOfTrackResponse.copyWith.fieldName(value)` for a single field.
class _$TrackResponseCWProxyImpl implements _$TrackResponseCWProxy {
  const _$TrackResponseCWProxyImpl(this._value);

  final TrackResponse _value;

  @override
  TrackResponse links(TrackLinks links) => call(links: links);

  @override
  TrackResponse albumId(int albumId) => call(albumId: albumId);

  @override
  TrackResponse fileId(int fileId) => call(fileId: fileId);

  @override
  TrackResponse id(int id) => call(id: id);

  @override
  TrackResponse isrcCode(String? isrcCode) => call(isrcCode: isrcCode);

  @override
  TrackResponse mediumIndex(int mediumIndex) => call(mediumIndex: mediumIndex);

  @override
  TrackResponse name(String? name) => call(name: name);

  @override
  TrackResponse recordingId(int recordingId) => call(recordingId: recordingId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `TrackResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// TrackResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  TrackResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? albumId = const $CopyWithPlaceholder(),
    Object? fileId = const $CopyWithPlaceholder(),
    Object? id = const $CopyWithPlaceholder(),
    Object? isrcCode = const $CopyWithPlaceholder(),
    Object? mediumIndex = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? recordingId = const $CopyWithPlaceholder(),
  }) {
    return TrackResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as TrackLinks,
      albumId: albumId == const $CopyWithPlaceholder() || albumId == null
          ? _value.albumId
          // ignore: cast_nullable_to_non_nullable
          : albumId as int,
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
      mediumIndex:
          mediumIndex == const $CopyWithPlaceholder() || mediumIndex == null
          ? _value.mediumIndex
          // ignore: cast_nullable_to_non_nullable
          : mediumIndex as int,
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

extension $TrackResponseCopyWith on TrackResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfTrackResponse.copyWith(...)` or `instanceOfTrackResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$TrackResponseCWProxy get copyWith => _$TrackResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TrackResponse _$TrackResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'TrackResponse',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        '_links',
        'album_id',
        'file_id',
        'id',
        'medium_index',
        'recording_id',
      ],
    );
    final val = TrackResponse(
      links: $checkedConvert(
        '_links',
        (v) => TrackLinks.fromJson(v as Map<String, dynamic>),
      ),
      albumId: $checkedConvert('album_id', (v) => (v as num).toInt()),
      fileId: $checkedConvert('file_id', (v) => (v as num).toInt()),
      id: $checkedConvert('id', (v) => (v as num).toInt()),
      isrcCode: $checkedConvert('isrc_code', (v) => v as String?),
      mediumIndex: $checkedConvert('medium_index', (v) => (v as num).toInt()),
      name: $checkedConvert('name', (v) => v as String?),
      recordingId: $checkedConvert('recording_id', (v) => (v as num).toInt()),
    );
    return val;
  },
  fieldKeyMap: const {
    'links': '_links',
    'albumId': 'album_id',
    'fileId': 'file_id',
    'isrcCode': 'isrc_code',
    'mediumIndex': 'medium_index',
    'recordingId': 'recording_id',
  },
);

Map<String, dynamic> _$TrackResponseToJson(TrackResponse instance) =>
    <String, dynamic>{
      '_links': instance.links.toJson(),
      'album_id': instance.albumId,
      'file_id': instance.fileId,
      'id': instance.id,
      'isrc_code': ?instance.isrcCode,
      'medium_index': instance.mediumIndex,
      'name': ?instance.name,
      'recording_id': instance.recordingId,
    };
