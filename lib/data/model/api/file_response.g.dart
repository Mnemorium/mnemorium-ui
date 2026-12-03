// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$FileResponseCWProxy {
  FileResponse links(FileLinks links);

  FileResponse id(int id);

  FileResponse isPublic(bool isPublic);

  FileResponse mimeType(String mimeType);

  FileResponse modifiedAt(DateTime modifiedAt);

  FileResponse origin(String origin);

  FileResponse path(String path);

  FileResponse sizeBytes(int sizeBytes);

  FileResponse uploadedDate(DateTime uploadedDate);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `FileResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// FileResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  FileResponse call({
    FileLinks links,
    int id,
    bool isPublic,
    String mimeType,
    DateTime modifiedAt,
    String origin,
    String path,
    int sizeBytes,
    DateTime uploadedDate,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfFileResponse.copyWith(...)` or call `instanceOfFileResponse.copyWith.fieldName(value)` for a single field.
class _$FileResponseCWProxyImpl implements _$FileResponseCWProxy {
  const _$FileResponseCWProxyImpl(this._value);

  final FileResponse _value;

  @override
  FileResponse links(FileLinks links) => call(links: links);

  @override
  FileResponse id(int id) => call(id: id);

  @override
  FileResponse isPublic(bool isPublic) => call(isPublic: isPublic);

  @override
  FileResponse mimeType(String mimeType) => call(mimeType: mimeType);

  @override
  FileResponse modifiedAt(DateTime modifiedAt) => call(modifiedAt: modifiedAt);

  @override
  FileResponse origin(String origin) => call(origin: origin);

  @override
  FileResponse path(String path) => call(path: path);

  @override
  FileResponse sizeBytes(int sizeBytes) => call(sizeBytes: sizeBytes);

  @override
  FileResponse uploadedDate(DateTime uploadedDate) =>
      call(uploadedDate: uploadedDate);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `FileResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// FileResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  FileResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? id = const $CopyWithPlaceholder(),
    Object? isPublic = const $CopyWithPlaceholder(),
    Object? mimeType = const $CopyWithPlaceholder(),
    Object? modifiedAt = const $CopyWithPlaceholder(),
    Object? origin = const $CopyWithPlaceholder(),
    Object? path = const $CopyWithPlaceholder(),
    Object? sizeBytes = const $CopyWithPlaceholder(),
    Object? uploadedDate = const $CopyWithPlaceholder(),
  }) {
    return FileResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as FileLinks,
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int,
      isPublic: isPublic == const $CopyWithPlaceholder() || isPublic == null
          ? _value.isPublic
          // ignore: cast_nullable_to_non_nullable
          : isPublic as bool,
      mimeType: mimeType == const $CopyWithPlaceholder() || mimeType == null
          ? _value.mimeType
          // ignore: cast_nullable_to_non_nullable
          : mimeType as String,
      modifiedAt:
          modifiedAt == const $CopyWithPlaceholder() || modifiedAt == null
          ? _value.modifiedAt
          // ignore: cast_nullable_to_non_nullable
          : modifiedAt as DateTime,
      origin: origin == const $CopyWithPlaceholder() || origin == null
          ? _value.origin
          // ignore: cast_nullable_to_non_nullable
          : origin as String,
      path: path == const $CopyWithPlaceholder() || path == null
          ? _value.path
          // ignore: cast_nullable_to_non_nullable
          : path as String,
      sizeBytes: sizeBytes == const $CopyWithPlaceholder() || sizeBytes == null
          ? _value.sizeBytes
          // ignore: cast_nullable_to_non_nullable
          : sizeBytes as int,
      uploadedDate:
          uploadedDate == const $CopyWithPlaceholder() || uploadedDate == null
          ? _value.uploadedDate
          // ignore: cast_nullable_to_non_nullable
          : uploadedDate as DateTime,
    );
  }
}

extension $FileResponseCopyWith on FileResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfFileResponse.copyWith(...)` or `instanceOfFileResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$FileResponseCWProxy get copyWith => _$FileResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FileResponse _$FileResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'FileResponse',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            '_links',
            'id',
            'is_public',
            'mime_type',
            'modified_at',
            'origin',
            'path',
            'size_bytes',
            'uploaded_date',
          ],
        );
        final val = FileResponse(
          links: $checkedConvert(
            '_links',
            (v) => FileLinks.fromJson(v as Map<String, dynamic>),
          ),
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          isPublic: $checkedConvert('is_public', (v) => v as bool),
          mimeType: $checkedConvert('mime_type', (v) => v as String),
          modifiedAt: $checkedConvert(
            'modified_at',
            (v) => DateTime.parse(v as String),
          ),
          origin: $checkedConvert('origin', (v) => v as String),
          path: $checkedConvert('path', (v) => v as String),
          sizeBytes: $checkedConvert('size_bytes', (v) => (v as num).toInt()),
          uploadedDate: $checkedConvert(
            'uploaded_date',
            (v) => DateTime.parse(v as String),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'links': '_links',
        'isPublic': 'is_public',
        'mimeType': 'mime_type',
        'modifiedAt': 'modified_at',
        'sizeBytes': 'size_bytes',
        'uploadedDate': 'uploaded_date',
      },
    );

Map<String, dynamic> _$FileResponseToJson(FileResponse instance) =>
    <String, dynamic>{
      '_links': instance.links.toJson(),
      'id': instance.id,
      'is_public': instance.isPublic,
      'mime_type': instance.mimeType,
      'modified_at': instance.modifiedAt.toIso8601String(),
      'origin': instance.origin,
      'path': instance.path,
      'size_bytes': instance.sizeBytes,
      'uploaded_date': instance.uploadedDate.toIso8601String(),
    };
