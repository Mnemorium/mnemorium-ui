// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'playlist_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PlaylistResponseCWProxy {
  PlaylistResponse links(PlaylistLinks links);

  PlaylistResponse coverImageId(int? coverImageId);

  PlaylistResponse createdAt(DateTime createdAt);

  PlaylistResponse id(int id);

  PlaylistResponse isPublic(bool isPublic);

  PlaylistResponse lastModifiedAt(DateTime lastModifiedAt);

  PlaylistResponse name(String name);

  PlaylistResponse ownerId(int ownerId);

  PlaylistResponse trackCount(int trackCount);

  PlaylistResponse tracks(List<PlaylistTrackResponse> tracks);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PlaylistResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PlaylistResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  PlaylistResponse call({
    PlaylistLinks links,
    int? coverImageId,
    DateTime createdAt,
    int id,
    bool isPublic,
    DateTime lastModifiedAt,
    String name,
    int ownerId,
    int trackCount,
    List<PlaylistTrackResponse> tracks,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPlaylistResponse.copyWith(...)` or call `instanceOfPlaylistResponse.copyWith.fieldName(value)` for a single field.
class _$PlaylistResponseCWProxyImpl implements _$PlaylistResponseCWProxy {
  const _$PlaylistResponseCWProxyImpl(this._value);

  final PlaylistResponse _value;

  @override
  PlaylistResponse links(PlaylistLinks links) => call(links: links);

  @override
  PlaylistResponse coverImageId(int? coverImageId) =>
      call(coverImageId: coverImageId);

  @override
  PlaylistResponse createdAt(DateTime createdAt) => call(createdAt: createdAt);

  @override
  PlaylistResponse id(int id) => call(id: id);

  @override
  PlaylistResponse isPublic(bool isPublic) => call(isPublic: isPublic);

  @override
  PlaylistResponse lastModifiedAt(DateTime lastModifiedAt) =>
      call(lastModifiedAt: lastModifiedAt);

  @override
  PlaylistResponse name(String name) => call(name: name);

  @override
  PlaylistResponse ownerId(int ownerId) => call(ownerId: ownerId);

  @override
  PlaylistResponse trackCount(int trackCount) => call(trackCount: trackCount);

  @override
  PlaylistResponse tracks(List<PlaylistTrackResponse> tracks) =>
      call(tracks: tracks);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PlaylistResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PlaylistResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PlaylistResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? coverImageId = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
    Object? id = const $CopyWithPlaceholder(),
    Object? isPublic = const $CopyWithPlaceholder(),
    Object? lastModifiedAt = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? ownerId = const $CopyWithPlaceholder(),
    Object? trackCount = const $CopyWithPlaceholder(),
    Object? tracks = const $CopyWithPlaceholder(),
  }) {
    return PlaylistResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as PlaylistLinks,
      coverImageId: coverImageId == const $CopyWithPlaceholder()
          ? _value.coverImageId
          // ignore: cast_nullable_to_non_nullable
          : coverImageId as int?,
      createdAt: createdAt == const $CopyWithPlaceholder() || createdAt == null
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as DateTime,
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int,
      isPublic: isPublic == const $CopyWithPlaceholder() || isPublic == null
          ? _value.isPublic
          // ignore: cast_nullable_to_non_nullable
          : isPublic as bool,
      lastModifiedAt:
          lastModifiedAt == const $CopyWithPlaceholder() ||
              lastModifiedAt == null
          ? _value.lastModifiedAt
          // ignore: cast_nullable_to_non_nullable
          : lastModifiedAt as DateTime,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      ownerId: ownerId == const $CopyWithPlaceholder() || ownerId == null
          ? _value.ownerId
          // ignore: cast_nullable_to_non_nullable
          : ownerId as int,
      trackCount:
          trackCount == const $CopyWithPlaceholder() || trackCount == null
          ? _value.trackCount
          // ignore: cast_nullable_to_non_nullable
          : trackCount as int,
      tracks: tracks == const $CopyWithPlaceholder() || tracks == null
          ? _value.tracks
          // ignore: cast_nullable_to_non_nullable
          : tracks as List<PlaylistTrackResponse>,
    );
  }
}

extension $PlaylistResponseCopyWith on PlaylistResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPlaylistResponse.copyWith(...)` or `instanceOfPlaylistResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PlaylistResponseCWProxy get copyWith => _$PlaylistResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlaylistResponse _$PlaylistResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'PlaylistResponse',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            '_links',
            'created_at',
            'id',
            'is_public',
            'last_modified_at',
            'name',
            'owner_id',
            'track_count',
            'tracks',
          ],
        );
        final val = PlaylistResponse(
          links: $checkedConvert(
            '_links',
            (v) => PlaylistLinks.fromJson(v as Map<String, dynamic>),
          ),
          coverImageId: $checkedConvert(
            'cover_image_id',
            (v) => (v as num?)?.toInt(),
          ),
          createdAt: $checkedConvert(
            'created_at',
            (v) => DateTime.parse(v as String),
          ),
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          isPublic: $checkedConvert('is_public', (v) => v as bool),
          lastModifiedAt: $checkedConvert(
            'last_modified_at',
            (v) => DateTime.parse(v as String),
          ),
          name: $checkedConvert('name', (v) => v as String),
          ownerId: $checkedConvert('owner_id', (v) => (v as num).toInt()),
          trackCount: $checkedConvert('track_count', (v) => (v as num).toInt()),
          tracks: $checkedConvert(
            'tracks',
            (v) => (v as List<dynamic>)
                .map(
                  (e) =>
                      PlaylistTrackResponse.fromJson(e as Map<String, dynamic>),
                )
                .toList(),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'links': '_links',
        'coverImageId': 'cover_image_id',
        'createdAt': 'created_at',
        'isPublic': 'is_public',
        'lastModifiedAt': 'last_modified_at',
        'ownerId': 'owner_id',
        'trackCount': 'track_count',
      },
    );

Map<String, dynamic> _$PlaylistResponseToJson(PlaylistResponse instance) =>
    <String, dynamic>{
      '_links': instance.links.toJson(),
      'cover_image_id': ?instance.coverImageId,
      'created_at': instance.createdAt.toIso8601String(),
      'id': instance.id,
      'is_public': instance.isPublic,
      'last_modified_at': instance.lastModifiedAt.toIso8601String(),
      'name': instance.name,
      'owner_id': instance.ownerId,
      'track_count': instance.trackCount,
      'tracks': instance.tracks.map((e) => e.toJson()).toList(),
    };
