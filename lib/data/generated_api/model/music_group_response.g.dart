// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'music_group_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MusicGroupResponseCWProxy {
  MusicGroupResponse links(MusicGroupLinks links);

  MusicGroupResponse coverImageId(int? coverImageId);

  MusicGroupResponse id(int id);

  MusicGroupResponse name(String name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicGroupResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicGroupResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  MusicGroupResponse call({
    MusicGroupLinks links,
    int? coverImageId,
    int id,
    String name,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMusicGroupResponse.copyWith(...)` or call `instanceOfMusicGroupResponse.copyWith.fieldName(value)` for a single field.
class _$MusicGroupResponseCWProxyImpl implements _$MusicGroupResponseCWProxy {
  const _$MusicGroupResponseCWProxyImpl(this._value);

  final MusicGroupResponse _value;

  @override
  MusicGroupResponse links(MusicGroupLinks links) => call(links: links);

  @override
  MusicGroupResponse coverImageId(int? coverImageId) =>
      call(coverImageId: coverImageId);

  @override
  MusicGroupResponse id(int id) => call(id: id);

  @override
  MusicGroupResponse name(String name) => call(name: name);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicGroupResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicGroupResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MusicGroupResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? coverImageId = const $CopyWithPlaceholder(),
    Object? id = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
  }) {
    return MusicGroupResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as MusicGroupLinks,
      coverImageId: coverImageId == const $CopyWithPlaceholder()
          ? _value.coverImageId
          // ignore: cast_nullable_to_non_nullable
          : coverImageId as int?,
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
    );
  }
}

extension $MusicGroupResponseCopyWith on MusicGroupResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMusicGroupResponse.copyWith(...)` or `instanceOfMusicGroupResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MusicGroupResponseCWProxy get copyWith =>
      _$MusicGroupResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MusicGroupResponse _$MusicGroupResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'MusicGroupResponse',
      json,
      ($checkedConvert) {
        $checkKeys(json, requiredKeys: const ['_links', 'id', 'name']);
        final val = MusicGroupResponse(
          links: $checkedConvert(
            '_links',
            (v) => MusicGroupLinks.fromJson(v as Map<String, dynamic>),
          ),
          coverImageId: $checkedConvert(
            'cover_image_id',
            (v) => (v as num?)?.toInt(),
          ),
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          name: $checkedConvert('name', (v) => v as String),
        );
        return val;
      },
      fieldKeyMap: const {'links': '_links', 'coverImageId': 'cover_image_id'},
    );

Map<String, dynamic> _$MusicGroupResponseToJson(MusicGroupResponse instance) =>
    <String, dynamic>{
      '_links': instance.links.toJson(),
      'cover_image_id': ?instance.coverImageId,
      'id': instance.id,
      'name': instance.name,
    };
