// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$VideoResponseCWProxy {
  VideoResponse codec(String codec);

  VideoResponse durationMs(double durationMs);

  VideoResponse fileId(int fileId);

  VideoResponse height(int height);

  VideoResponse id(int id);

  VideoResponse scanType(ScanType scanType);

  VideoResponse width(int width);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `VideoResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VideoResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  VideoResponse call({
    String codec,
    double durationMs,
    int fileId,
    int height,
    int id,
    ScanType scanType,
    int width,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfVideoResponse.copyWith(...)` or call `instanceOfVideoResponse.copyWith.fieldName(value)` for a single field.
class _$VideoResponseCWProxyImpl implements _$VideoResponseCWProxy {
  const _$VideoResponseCWProxyImpl(this._value);

  final VideoResponse _value;

  @override
  VideoResponse codec(String codec) => call(codec: codec);

  @override
  VideoResponse durationMs(double durationMs) => call(durationMs: durationMs);

  @override
  VideoResponse fileId(int fileId) => call(fileId: fileId);

  @override
  VideoResponse height(int height) => call(height: height);

  @override
  VideoResponse id(int id) => call(id: id);

  @override
  VideoResponse scanType(ScanType scanType) => call(scanType: scanType);

  @override
  VideoResponse width(int width) => call(width: width);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `VideoResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VideoResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  VideoResponse call({
    Object? codec = const $CopyWithPlaceholder(),
    Object? durationMs = const $CopyWithPlaceholder(),
    Object? fileId = const $CopyWithPlaceholder(),
    Object? height = const $CopyWithPlaceholder(),
    Object? id = const $CopyWithPlaceholder(),
    Object? scanType = const $CopyWithPlaceholder(),
    Object? width = const $CopyWithPlaceholder(),
  }) {
    return VideoResponse(
      codec: codec == const $CopyWithPlaceholder() || codec == null
          ? _value.codec
          // ignore: cast_nullable_to_non_nullable
          : codec as String,
      durationMs:
          durationMs == const $CopyWithPlaceholder() || durationMs == null
          ? _value.durationMs
          // ignore: cast_nullable_to_non_nullable
          : durationMs as double,
      fileId: fileId == const $CopyWithPlaceholder() || fileId == null
          ? _value.fileId
          // ignore: cast_nullable_to_non_nullable
          : fileId as int,
      height: height == const $CopyWithPlaceholder() || height == null
          ? _value.height
          // ignore: cast_nullable_to_non_nullable
          : height as int,
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int,
      scanType: scanType == const $CopyWithPlaceholder() || scanType == null
          ? _value.scanType
          // ignore: cast_nullable_to_non_nullable
          : scanType as ScanType,
      width: width == const $CopyWithPlaceholder() || width == null
          ? _value.width
          // ignore: cast_nullable_to_non_nullable
          : width as int,
    );
  }
}

extension $VideoResponseCopyWith on VideoResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfVideoResponse.copyWith(...)` or `instanceOfVideoResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$VideoResponseCWProxy get copyWith => _$VideoResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VideoResponse _$VideoResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'VideoResponse',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            'codec',
            'duration_ms',
            'file_id',
            'height',
            'id',
            'scan_type',
            'width',
          ],
        );
        final val = VideoResponse(
          codec: $checkedConvert('codec', (v) => v as String),
          durationMs: $checkedConvert(
            'duration_ms',
            (v) => (v as num).toDouble(),
          ),
          fileId: $checkedConvert('file_id', (v) => (v as num).toInt()),
          height: $checkedConvert('height', (v) => (v as num).toInt()),
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          scanType: $checkedConvert(
            'scan_type',
            (v) => $enumDecode(
              _$ScanTypeEnumMap,
              v,
              unknownValue: ScanType.unknownDefaultOpenApi,
            ),
          ),
          width: $checkedConvert('width', (v) => (v as num).toInt()),
        );
        return val;
      },
      fieldKeyMap: const {
        'durationMs': 'duration_ms',
        'fileId': 'file_id',
        'scanType': 'scan_type',
      },
    );

Map<String, dynamic> _$VideoResponseToJson(VideoResponse instance) =>
    <String, dynamic>{
      'codec': instance.codec,
      'duration_ms': instance.durationMs,
      'file_id': instance.fileId,
      'height': instance.height,
      'id': instance.id,
      'scan_type': _$ScanTypeEnumMap[instance.scanType]!,
      'width': instance.width,
    };

const _$ScanTypeEnumMap = {
  ScanType.INTERLACED: 'INTERLACED',
  ScanType.MBAFF: 'MBAFF',
  ScanType.PAFF: 'PAFF',
  ScanType.PROGRESSIVE: 'PROGRESSIVE',
  ScanType.unknownDefaultOpenApi: 'unknown_default_open_api',
};
