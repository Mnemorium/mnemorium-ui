// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'music_metadata_document_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MusicMetadataDocumentResponseCWProxy {
  MusicMetadataDocumentResponse links(SelfLinks links);

  MusicMetadataDocumentResponse available(bool available);

  MusicMetadataDocumentResponse metadata(MusicMetadataResponse? metadata);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicMetadataDocumentResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicMetadataDocumentResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  MusicMetadataDocumentResponse call({
    SelfLinks links,
    bool available,
    MusicMetadataResponse? metadata,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMusicMetadataDocumentResponse.copyWith(...)` or call `instanceOfMusicMetadataDocumentResponse.copyWith.fieldName(value)` for a single field.
class _$MusicMetadataDocumentResponseCWProxyImpl
    implements _$MusicMetadataDocumentResponseCWProxy {
  const _$MusicMetadataDocumentResponseCWProxyImpl(this._value);

  final MusicMetadataDocumentResponse _value;

  @override
  MusicMetadataDocumentResponse links(SelfLinks links) => call(links: links);

  @override
  MusicMetadataDocumentResponse available(bool available) =>
      call(available: available);

  @override
  MusicMetadataDocumentResponse metadata(MusicMetadataResponse? metadata) =>
      call(metadata: metadata);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicMetadataDocumentResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicMetadataDocumentResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MusicMetadataDocumentResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? available = const $CopyWithPlaceholder(),
    Object? metadata = const $CopyWithPlaceholder(),
  }) {
    return MusicMetadataDocumentResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as SelfLinks,
      available: available == const $CopyWithPlaceholder() || available == null
          ? _value.available
          // ignore: cast_nullable_to_non_nullable
          : available as bool,
      metadata: metadata == const $CopyWithPlaceholder()
          ? _value.metadata
          // ignore: cast_nullable_to_non_nullable
          : metadata as MusicMetadataResponse?,
    );
  }
}

extension $MusicMetadataDocumentResponseCopyWith
    on MusicMetadataDocumentResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMusicMetadataDocumentResponse.copyWith(...)` or `instanceOfMusicMetadataDocumentResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MusicMetadataDocumentResponseCWProxy get copyWith =>
      _$MusicMetadataDocumentResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MusicMetadataDocumentResponse _$MusicMetadataDocumentResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MusicMetadataDocumentResponse', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['_links', 'available']);
  final val = MusicMetadataDocumentResponse(
    links: $checkedConvert(
      '_links',
      (v) => SelfLinks.fromJson(v as Map<String, dynamic>),
    ),
    available: $checkedConvert('available', (v) => v as bool),
    metadata: $checkedConvert(
      'metadata',
      (v) => v == null
          ? null
          : MusicMetadataResponse.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
}, fieldKeyMap: const {'links': '_links'});

Map<String, dynamic> _$MusicMetadataDocumentResponseToJson(
  MusicMetadataDocumentResponse instance,
) => <String, dynamic>{
  '_links': instance.links.toJson(),
  'available': instance.available,
  'metadata': ?instance.metadata?.toJson(),
};
