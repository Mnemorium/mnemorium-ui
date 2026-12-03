// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resource_body.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ResourceBodyCWProxy {
  ResourceBody id(int id);

  ResourceBody kind(ResourceKindWire kind);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ResourceBody(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ResourceBody(...).copyWith(id: 12, name: "My name")
  /// ```
  ResourceBody call({int id, ResourceKindWire kind});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfResourceBody.copyWith(...)` or call `instanceOfResourceBody.copyWith.fieldName(value)` for a single field.
class _$ResourceBodyCWProxyImpl implements _$ResourceBodyCWProxy {
  const _$ResourceBodyCWProxyImpl(this._value);

  final ResourceBody _value;

  @override
  ResourceBody id(int id) => call(id: id);

  @override
  ResourceBody kind(ResourceKindWire kind) => call(kind: kind);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ResourceBody(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ResourceBody(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ResourceBody call({
    Object? id = const $CopyWithPlaceholder(),
    Object? kind = const $CopyWithPlaceholder(),
  }) {
    return ResourceBody(
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int,
      kind: kind == const $CopyWithPlaceholder() || kind == null
          ? _value.kind
          // ignore: cast_nullable_to_non_nullable
          : kind as ResourceKindWire,
    );
  }
}

extension $ResourceBodyCopyWith on ResourceBody {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfResourceBody.copyWith(...)` or `instanceOfResourceBody.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ResourceBodyCWProxy get copyWith => _$ResourceBodyCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResourceBody _$ResourceBodyFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ResourceBody', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['id', 'kind']);
      final val = ResourceBody(
        id: $checkedConvert('id', (v) => (v as num).toInt()),
        kind: $checkedConvert(
          'kind',
          (v) => $enumDecode(
            _$ResourceKindWireEnumMap,
            v,
            unknownValue: ResourceKindWire.unknownDefaultOpenApi,
          ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ResourceBodyToJson(ResourceBody instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kind': _$ResourceKindWireEnumMap[instance.kind]!,
    };

const _$ResourceKindWireEnumMap = {
  ResourceKindWire.AUDIO: 'AUDIO',
  ResourceKindWire.CATALOGUE: 'CATALOGUE',
  ResourceKindWire.EPISODE: 'EPISODE',
  ResourceKindWire.FILE: 'FILE',
  ResourceKindWire.GALLERY: 'GALLERY',
  ResourceKindWire.GALLERY_COLLECTION: 'GALLERY_COLLECTION',
  ResourceKindWire.GALLERY_ITEM: 'GALLERY_ITEM',
  ResourceKindWire.IMAGE: 'IMAGE',
  ResourceKindWire.INSTANCE: 'INSTANCE',
  ResourceKindWire.LIBRARY: 'LIBRARY',
  ResourceKindWire.MOVIE: 'MOVIE',
  ResourceKindWire.MUSIC_ALBUM: 'MUSIC_ALBUM',
  ResourceKindWire.MUSIC_GROUP: 'MUSIC_GROUP',
  ResourceKindWire.MUSIC_MEDIUM: 'MUSIC_MEDIUM',
  ResourceKindWire.MUSIC_PLAYLIST: 'MUSIC_PLAYLIST',
  ResourceKindWire.MUSIC_RECORDING: 'MUSIC_RECORDING',
  ResourceKindWire.PLAYLIST_COLLECTION: 'PLAYLIST_COLLECTION',
  ResourceKindWire.SEASON: 'SEASON',
  ResourceKindWire.SERIES: 'SERIES',
  ResourceKindWire.UPLOAD: 'UPLOAD',
  ResourceKindWire.UPLOAD_COLLECTION: 'UPLOAD_COLLECTION',
  ResourceKindWire.USER: 'USER',
  ResourceKindWire.USER_COLLECTION: 'USER_COLLECTION',
  ResourceKindWire.VIDEO: 'VIDEO',
  ResourceKindWire.unknownDefaultOpenApi: 'unknown_default_open_api',
};
