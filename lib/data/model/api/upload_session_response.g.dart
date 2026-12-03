// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_session_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$UploadSessionResponseCWProxy {
  UploadSessionResponse links(UploadSessionLinks links);

  UploadSessionResponse bitmap(String bitmap);

  UploadSessionResponse expiresAt(DateTime expiresAt);

  UploadSessionResponse fileId(int? fileId);

  UploadSessionResponse isFinished(bool isFinished);

  UploadSessionResponse totalChunks(int totalChunks);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `UploadSessionResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// UploadSessionResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  UploadSessionResponse call({
    UploadSessionLinks links,
    String bitmap,
    DateTime expiresAt,
    int? fileId,
    bool isFinished,
    int totalChunks,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfUploadSessionResponse.copyWith(...)` or call `instanceOfUploadSessionResponse.copyWith.fieldName(value)` for a single field.
class _$UploadSessionResponseCWProxyImpl
    implements _$UploadSessionResponseCWProxy {
  const _$UploadSessionResponseCWProxyImpl(this._value);

  final UploadSessionResponse _value;

  @override
  UploadSessionResponse links(UploadSessionLinks links) => call(links: links);

  @override
  UploadSessionResponse bitmap(String bitmap) => call(bitmap: bitmap);

  @override
  UploadSessionResponse expiresAt(DateTime expiresAt) =>
      call(expiresAt: expiresAt);

  @override
  UploadSessionResponse fileId(int? fileId) => call(fileId: fileId);

  @override
  UploadSessionResponse isFinished(bool isFinished) =>
      call(isFinished: isFinished);

  @override
  UploadSessionResponse totalChunks(int totalChunks) =>
      call(totalChunks: totalChunks);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `UploadSessionResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// UploadSessionResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  UploadSessionResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? bitmap = const $CopyWithPlaceholder(),
    Object? expiresAt = const $CopyWithPlaceholder(),
    Object? fileId = const $CopyWithPlaceholder(),
    Object? isFinished = const $CopyWithPlaceholder(),
    Object? totalChunks = const $CopyWithPlaceholder(),
  }) {
    return UploadSessionResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as UploadSessionLinks,
      bitmap: bitmap == const $CopyWithPlaceholder() || bitmap == null
          ? _value.bitmap
          // ignore: cast_nullable_to_non_nullable
          : bitmap as String,
      expiresAt: expiresAt == const $CopyWithPlaceholder() || expiresAt == null
          ? _value.expiresAt
          // ignore: cast_nullable_to_non_nullable
          : expiresAt as DateTime,
      fileId: fileId == const $CopyWithPlaceholder()
          ? _value.fileId
          // ignore: cast_nullable_to_non_nullable
          : fileId as int?,
      isFinished:
          isFinished == const $CopyWithPlaceholder() || isFinished == null
          ? _value.isFinished
          // ignore: cast_nullable_to_non_nullable
          : isFinished as bool,
      totalChunks:
          totalChunks == const $CopyWithPlaceholder() || totalChunks == null
          ? _value.totalChunks
          // ignore: cast_nullable_to_non_nullable
          : totalChunks as int,
    );
  }
}

extension $UploadSessionResponseCopyWith on UploadSessionResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfUploadSessionResponse.copyWith(...)` or `instanceOfUploadSessionResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$UploadSessionResponseCWProxy get copyWith =>
      _$UploadSessionResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UploadSessionResponse _$UploadSessionResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'UploadSessionResponse',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        '_links',
        'bitmap',
        'expires_at',
        'is_finished',
        'total_chunks',
      ],
    );
    final val = UploadSessionResponse(
      links: $checkedConvert(
        '_links',
        (v) => UploadSessionLinks.fromJson(v as Map<String, dynamic>),
      ),
      bitmap: $checkedConvert('bitmap', (v) => v as String),
      expiresAt: $checkedConvert(
        'expires_at',
        (v) => DateTime.parse(v as String),
      ),
      fileId: $checkedConvert('file_id', (v) => (v as num?)?.toInt()),
      isFinished: $checkedConvert('is_finished', (v) => v as bool),
      totalChunks: $checkedConvert('total_chunks', (v) => (v as num).toInt()),
    );
    return val;
  },
  fieldKeyMap: const {
    'links': '_links',
    'expiresAt': 'expires_at',
    'fileId': 'file_id',
    'isFinished': 'is_finished',
    'totalChunks': 'total_chunks',
  },
);

Map<String, dynamic> _$UploadSessionResponseToJson(
  UploadSessionResponse instance,
) => <String, dynamic>{
  '_links': instance.links.toJson(),
  'bitmap': instance.bitmap,
  'expires_at': instance.expiresAt.toIso8601String(),
  'file_id': ?instance.fileId,
  'is_finished': instance.isFinished,
  'total_chunks': instance.totalChunks,
};
