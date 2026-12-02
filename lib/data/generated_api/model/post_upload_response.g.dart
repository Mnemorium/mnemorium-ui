// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_upload_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PostUploadResponseCWProxy {
  PostUploadResponse links(UploadSessionLinks links);

  PostUploadResponse chunkSize(int chunkSize);

  PostUploadResponse expiresAt(DateTime expiresAt);

  PostUploadResponse uploadId(int uploadId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PostUploadResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PostUploadResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  PostUploadResponse call({
    UploadSessionLinks links,
    int chunkSize,
    DateTime expiresAt,
    int uploadId,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPostUploadResponse.copyWith(...)` or call `instanceOfPostUploadResponse.copyWith.fieldName(value)` for a single field.
class _$PostUploadResponseCWProxyImpl implements _$PostUploadResponseCWProxy {
  const _$PostUploadResponseCWProxyImpl(this._value);

  final PostUploadResponse _value;

  @override
  PostUploadResponse links(UploadSessionLinks links) => call(links: links);

  @override
  PostUploadResponse chunkSize(int chunkSize) => call(chunkSize: chunkSize);

  @override
  PostUploadResponse expiresAt(DateTime expiresAt) =>
      call(expiresAt: expiresAt);

  @override
  PostUploadResponse uploadId(int uploadId) => call(uploadId: uploadId);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PostUploadResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PostUploadResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PostUploadResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? chunkSize = const $CopyWithPlaceholder(),
    Object? expiresAt = const $CopyWithPlaceholder(),
    Object? uploadId = const $CopyWithPlaceholder(),
  }) {
    return PostUploadResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as UploadSessionLinks,
      chunkSize: chunkSize == const $CopyWithPlaceholder() || chunkSize == null
          ? _value.chunkSize
          // ignore: cast_nullable_to_non_nullable
          : chunkSize as int,
      expiresAt: expiresAt == const $CopyWithPlaceholder() || expiresAt == null
          ? _value.expiresAt
          // ignore: cast_nullable_to_non_nullable
          : expiresAt as DateTime,
      uploadId: uploadId == const $CopyWithPlaceholder() || uploadId == null
          ? _value.uploadId
          // ignore: cast_nullable_to_non_nullable
          : uploadId as int,
    );
  }
}

extension $PostUploadResponseCopyWith on PostUploadResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPostUploadResponse.copyWith(...)` or `instanceOfPostUploadResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PostUploadResponseCWProxy get copyWith =>
      _$PostUploadResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostUploadResponse _$PostUploadResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'PostUploadResponse',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            '_links',
            'chunk_size',
            'expires_at',
            'upload_id',
          ],
        );
        final val = PostUploadResponse(
          links: $checkedConvert(
            '_links',
            (v) => UploadSessionLinks.fromJson(v as Map<String, dynamic>),
          ),
          chunkSize: $checkedConvert('chunk_size', (v) => (v as num).toInt()),
          expiresAt: $checkedConvert(
            'expires_at',
            (v) => DateTime.parse(v as String),
          ),
          uploadId: $checkedConvert('upload_id', (v) => (v as num).toInt()),
        );
        return val;
      },
      fieldKeyMap: const {
        'links': '_links',
        'chunkSize': 'chunk_size',
        'expiresAt': 'expires_at',
        'uploadId': 'upload_id',
      },
    );

Map<String, dynamic> _$PostUploadResponseToJson(PostUploadResponse instance) =>
    <String, dynamic>{
      '_links': instance.links.toJson(),
      'chunk_size': instance.chunkSize,
      'expires_at': instance.expiresAt.toIso8601String(),
      'upload_id': instance.uploadId,
    };
