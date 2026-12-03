// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_upload_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PostUploadRequestCWProxy {
  PostUploadRequest contentType(String contentType);

  PostUploadRequest fileName(String fileName);

  PostUploadRequest fileSize(int fileSize);

  PostUploadRequest integrityHash(String integrityHash);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PostUploadRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PostUploadRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  PostUploadRequest call({
    String contentType,
    String fileName,
    int fileSize,
    String integrityHash,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPostUploadRequest.copyWith(...)` or call `instanceOfPostUploadRequest.copyWith.fieldName(value)` for a single field.
class _$PostUploadRequestCWProxyImpl implements _$PostUploadRequestCWProxy {
  const _$PostUploadRequestCWProxyImpl(this._value);

  final PostUploadRequest _value;

  @override
  PostUploadRequest contentType(String contentType) =>
      call(contentType: contentType);

  @override
  PostUploadRequest fileName(String fileName) => call(fileName: fileName);

  @override
  PostUploadRequest fileSize(int fileSize) => call(fileSize: fileSize);

  @override
  PostUploadRequest integrityHash(String integrityHash) =>
      call(integrityHash: integrityHash);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PostUploadRequest(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PostUploadRequest(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PostUploadRequest call({
    Object? contentType = const $CopyWithPlaceholder(),
    Object? fileName = const $CopyWithPlaceholder(),
    Object? fileSize = const $CopyWithPlaceholder(),
    Object? integrityHash = const $CopyWithPlaceholder(),
  }) {
    return PostUploadRequest(
      contentType:
          contentType == const $CopyWithPlaceholder() || contentType == null
          ? _value.contentType
          // ignore: cast_nullable_to_non_nullable
          : contentType as String,
      fileName: fileName == const $CopyWithPlaceholder() || fileName == null
          ? _value.fileName
          // ignore: cast_nullable_to_non_nullable
          : fileName as String,
      fileSize: fileSize == const $CopyWithPlaceholder() || fileSize == null
          ? _value.fileSize
          // ignore: cast_nullable_to_non_nullable
          : fileSize as int,
      integrityHash:
          integrityHash == const $CopyWithPlaceholder() || integrityHash == null
          ? _value.integrityHash
          // ignore: cast_nullable_to_non_nullable
          : integrityHash as String,
    );
  }
}

extension $PostUploadRequestCopyWith on PostUploadRequest {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPostUploadRequest.copyWith(...)` or `instanceOfPostUploadRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PostUploadRequestCWProxy get copyWith =>
      _$PostUploadRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostUploadRequest _$PostUploadRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'PostUploadRequest',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            'content_type',
            'file_name',
            'file_size',
            'integrity_hash',
          ],
        );
        final val = PostUploadRequest(
          contentType: $checkedConvert('content_type', (v) => v as String),
          fileName: $checkedConvert('file_name', (v) => v as String),
          fileSize: $checkedConvert('file_size', (v) => (v as num).toInt()),
          integrityHash: $checkedConvert('integrity_hash', (v) => v as String),
        );
        return val;
      },
      fieldKeyMap: const {
        'contentType': 'content_type',
        'fileName': 'file_name',
        'fileSize': 'file_size',
        'integrityHash': 'integrity_hash',
      },
    );

Map<String, dynamic> _$PostUploadRequestToJson(PostUploadRequest instance) =>
    <String, dynamic>{
      'content_type': instance.contentType,
      'file_name': instance.fileName,
      'file_size': instance.fileSize,
      'integrity_hash': instance.integrityHash,
    };
