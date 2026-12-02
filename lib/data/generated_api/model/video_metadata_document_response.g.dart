// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_metadata_document_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$VideoMetadataDocumentResponseCWProxy {
  VideoMetadataDocumentResponse links(SelfLinks links);

  VideoMetadataDocumentResponse available(bool available);

  VideoMetadataDocumentResponse metadata(VideoMetadataResponse? metadata);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `VideoMetadataDocumentResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VideoMetadataDocumentResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  VideoMetadataDocumentResponse call({
    SelfLinks links,
    bool available,
    VideoMetadataResponse? metadata,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfVideoMetadataDocumentResponse.copyWith(...)` or call `instanceOfVideoMetadataDocumentResponse.copyWith.fieldName(value)` for a single field.
class _$VideoMetadataDocumentResponseCWProxyImpl
    implements _$VideoMetadataDocumentResponseCWProxy {
  const _$VideoMetadataDocumentResponseCWProxyImpl(this._value);

  final VideoMetadataDocumentResponse _value;

  @override
  VideoMetadataDocumentResponse links(SelfLinks links) => call(links: links);

  @override
  VideoMetadataDocumentResponse available(bool available) =>
      call(available: available);

  @override
  VideoMetadataDocumentResponse metadata(VideoMetadataResponse? metadata) =>
      call(metadata: metadata);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `VideoMetadataDocumentResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VideoMetadataDocumentResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  VideoMetadataDocumentResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? available = const $CopyWithPlaceholder(),
    Object? metadata = const $CopyWithPlaceholder(),
  }) {
    return VideoMetadataDocumentResponse(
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
          : metadata as VideoMetadataResponse?,
    );
  }
}

extension $VideoMetadataDocumentResponseCopyWith
    on VideoMetadataDocumentResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfVideoMetadataDocumentResponse.copyWith(...)` or `instanceOfVideoMetadataDocumentResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$VideoMetadataDocumentResponseCWProxy get copyWith =>
      _$VideoMetadataDocumentResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VideoMetadataDocumentResponse _$VideoMetadataDocumentResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('VideoMetadataDocumentResponse', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['_links', 'available']);
  final val = VideoMetadataDocumentResponse(
    links: $checkedConvert(
      '_links',
      (v) => SelfLinks.fromJson(v as Map<String, dynamic>),
    ),
    available: $checkedConvert('available', (v) => v as bool),
    metadata: $checkedConvert(
      'metadata',
      (v) => v == null
          ? null
          : VideoMetadataResponse.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
}, fieldKeyMap: const {'links': '_links'});

Map<String, dynamic> _$VideoMetadataDocumentResponseToJson(
  VideoMetadataDocumentResponse instance,
) => <String, dynamic>{
  '_links': instance.links.toJson(),
  'available': instance.available,
  'metadata': ?instance.metadata?.toJson(),
};
