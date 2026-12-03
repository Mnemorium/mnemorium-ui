// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'asset_video_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AssetVideoResponseCWProxy {
  AssetVideoResponse links(AssetVideoLinks links);

  AssetVideoResponse codec(String codec);

  AssetVideoResponse colorId(String colorId);

  AssetVideoResponse durationMs(double durationMs);

  AssetVideoResponse fileId(int fileId);

  AssetVideoResponse frameCount(int frameCount);

  AssetVideoResponse height(int height);

  AssetVideoResponse id(int id);

  AssetVideoResponse scanType(ScanType scanType);

  AssetVideoResponse width(int width);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AssetVideoResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AssetVideoResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  AssetVideoResponse call({
    AssetVideoLinks links,
    String codec,
    String colorId,
    double durationMs,
    int fileId,
    int frameCount,
    int height,
    int id,
    ScanType scanType,
    int width,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAssetVideoResponse.copyWith(...)` or call `instanceOfAssetVideoResponse.copyWith.fieldName(value)` for a single field.
class _$AssetVideoResponseCWProxyImpl implements _$AssetVideoResponseCWProxy {
  const _$AssetVideoResponseCWProxyImpl(this._value);

  final AssetVideoResponse _value;

  @override
  AssetVideoResponse links(AssetVideoLinks links) => call(links: links);

  @override
  AssetVideoResponse codec(String codec) => call(codec: codec);

  @override
  AssetVideoResponse colorId(String colorId) => call(colorId: colorId);

  @override
  AssetVideoResponse durationMs(double durationMs) =>
      call(durationMs: durationMs);

  @override
  AssetVideoResponse fileId(int fileId) => call(fileId: fileId);

  @override
  AssetVideoResponse frameCount(int frameCount) => call(frameCount: frameCount);

  @override
  AssetVideoResponse height(int height) => call(height: height);

  @override
  AssetVideoResponse id(int id) => call(id: id);

  @override
  AssetVideoResponse scanType(ScanType scanType) => call(scanType: scanType);

  @override
  AssetVideoResponse width(int width) => call(width: width);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AssetVideoResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AssetVideoResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AssetVideoResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? codec = const $CopyWithPlaceholder(),
    Object? colorId = const $CopyWithPlaceholder(),
    Object? durationMs = const $CopyWithPlaceholder(),
    Object? fileId = const $CopyWithPlaceholder(),
    Object? frameCount = const $CopyWithPlaceholder(),
    Object? height = const $CopyWithPlaceholder(),
    Object? id = const $CopyWithPlaceholder(),
    Object? scanType = const $CopyWithPlaceholder(),
    Object? width = const $CopyWithPlaceholder(),
  }) {
    return AssetVideoResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as AssetVideoLinks,
      codec: codec == const $CopyWithPlaceholder() || codec == null
          ? _value.codec
          // ignore: cast_nullable_to_non_nullable
          : codec as String,
      colorId: colorId == const $CopyWithPlaceholder() || colorId == null
          ? _value.colorId
          // ignore: cast_nullable_to_non_nullable
          : colorId as String,
      durationMs:
          durationMs == const $CopyWithPlaceholder() || durationMs == null
          ? _value.durationMs
          // ignore: cast_nullable_to_non_nullable
          : durationMs as double,
      fileId: fileId == const $CopyWithPlaceholder() || fileId == null
          ? _value.fileId
          // ignore: cast_nullable_to_non_nullable
          : fileId as int,
      frameCount:
          frameCount == const $CopyWithPlaceholder() || frameCount == null
          ? _value.frameCount
          // ignore: cast_nullable_to_non_nullable
          : frameCount as int,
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

extension $AssetVideoResponseCopyWith on AssetVideoResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAssetVideoResponse.copyWith(...)` or `instanceOfAssetVideoResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AssetVideoResponseCWProxy get copyWith =>
      _$AssetVideoResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AssetVideoResponse _$AssetVideoResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'AssetVideoResponse',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            '_links',
            'codec',
            'color_id',
            'duration_ms',
            'file_id',
            'frame_count',
            'height',
            'id',
            'scan_type',
            'width',
          ],
        );
        final val = AssetVideoResponse(
          links: $checkedConvert(
            '_links',
            (v) => AssetVideoLinks.fromJson(v as Map<String, dynamic>),
          ),
          codec: $checkedConvert('codec', (v) => v as String),
          colorId: $checkedConvert('color_id', (v) => v as String),
          durationMs: $checkedConvert(
            'duration_ms',
            (v) => (v as num).toDouble(),
          ),
          fileId: $checkedConvert('file_id', (v) => (v as num).toInt()),
          frameCount: $checkedConvert('frame_count', (v) => (v as num).toInt()),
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
        'links': '_links',
        'colorId': 'color_id',
        'durationMs': 'duration_ms',
        'fileId': 'file_id',
        'frameCount': 'frame_count',
        'scanType': 'scan_type',
      },
    );

Map<String, dynamic> _$AssetVideoResponseToJson(AssetVideoResponse instance) =>
    <String, dynamic>{
      '_links': instance.links.toJson(),
      'codec': instance.codec,
      'color_id': instance.colorId,
      'duration_ms': instance.durationMs,
      'file_id': instance.fileId,
      'frame_count': instance.frameCount,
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
