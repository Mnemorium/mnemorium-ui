// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'asset_audio_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AssetAudioResponseCWProxy {
  AssetAudioResponse links(AssetAudioLinks links);

  AssetAudioResponse bitDepth(int? bitDepth);

  AssetAudioResponse blockSize(int? blockSize);

  AssetAudioResponse codec(String codec);

  AssetAudioResponse durationMs(double? durationMs);

  AssetAudioResponse fileId(int fileId);

  AssetAudioResponse id(int id);

  AssetAudioResponse name(String name);

  AssetAudioResponse sampleRateHz(double? sampleRateHz);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AssetAudioResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AssetAudioResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  AssetAudioResponse call({
    AssetAudioLinks links,
    int? bitDepth,
    int? blockSize,
    String codec,
    double? durationMs,
    int fileId,
    int id,
    String name,
    double? sampleRateHz,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfAssetAudioResponse.copyWith(...)` or call `instanceOfAssetAudioResponse.copyWith.fieldName(value)` for a single field.
class _$AssetAudioResponseCWProxyImpl implements _$AssetAudioResponseCWProxy {
  const _$AssetAudioResponseCWProxyImpl(this._value);

  final AssetAudioResponse _value;

  @override
  AssetAudioResponse links(AssetAudioLinks links) => call(links: links);

  @override
  AssetAudioResponse bitDepth(int? bitDepth) => call(bitDepth: bitDepth);

  @override
  AssetAudioResponse blockSize(int? blockSize) => call(blockSize: blockSize);

  @override
  AssetAudioResponse codec(String codec) => call(codec: codec);

  @override
  AssetAudioResponse durationMs(double? durationMs) =>
      call(durationMs: durationMs);

  @override
  AssetAudioResponse fileId(int fileId) => call(fileId: fileId);

  @override
  AssetAudioResponse id(int id) => call(id: id);

  @override
  AssetAudioResponse name(String name) => call(name: name);

  @override
  AssetAudioResponse sampleRateHz(double? sampleRateHz) =>
      call(sampleRateHz: sampleRateHz);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `AssetAudioResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// AssetAudioResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  AssetAudioResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? bitDepth = const $CopyWithPlaceholder(),
    Object? blockSize = const $CopyWithPlaceholder(),
    Object? codec = const $CopyWithPlaceholder(),
    Object? durationMs = const $CopyWithPlaceholder(),
    Object? fileId = const $CopyWithPlaceholder(),
    Object? id = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? sampleRateHz = const $CopyWithPlaceholder(),
  }) {
    return AssetAudioResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as AssetAudioLinks,
      bitDepth: bitDepth == const $CopyWithPlaceholder()
          ? _value.bitDepth
          // ignore: cast_nullable_to_non_nullable
          : bitDepth as int?,
      blockSize: blockSize == const $CopyWithPlaceholder()
          ? _value.blockSize
          // ignore: cast_nullable_to_non_nullable
          : blockSize as int?,
      codec: codec == const $CopyWithPlaceholder() || codec == null
          ? _value.codec
          // ignore: cast_nullable_to_non_nullable
          : codec as String,
      durationMs: durationMs == const $CopyWithPlaceholder()
          ? _value.durationMs
          // ignore: cast_nullable_to_non_nullable
          : durationMs as double?,
      fileId: fileId == const $CopyWithPlaceholder() || fileId == null
          ? _value.fileId
          // ignore: cast_nullable_to_non_nullable
          : fileId as int,
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      sampleRateHz: sampleRateHz == const $CopyWithPlaceholder()
          ? _value.sampleRateHz
          // ignore: cast_nullable_to_non_nullable
          : sampleRateHz as double?,
    );
  }
}

extension $AssetAudioResponseCopyWith on AssetAudioResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfAssetAudioResponse.copyWith(...)` or `instanceOfAssetAudioResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AssetAudioResponseCWProxy get copyWith =>
      _$AssetAudioResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AssetAudioResponse _$AssetAudioResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'AssetAudioResponse',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const ['_links', 'codec', 'file_id', 'id', 'name'],
        );
        final val = AssetAudioResponse(
          links: $checkedConvert(
            '_links',
            (v) => AssetAudioLinks.fromJson(v as Map<String, dynamic>),
          ),
          bitDepth: $checkedConvert('bit_depth', (v) => (v as num?)?.toInt()),
          blockSize: $checkedConvert('block_size', (v) => (v as num?)?.toInt()),
          codec: $checkedConvert('codec', (v) => v as String),
          durationMs: $checkedConvert(
            'duration_ms',
            (v) => (v as num?)?.toDouble(),
          ),
          fileId: $checkedConvert('file_id', (v) => (v as num).toInt()),
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          name: $checkedConvert('name', (v) => v as String),
          sampleRateHz: $checkedConvert(
            'sample_rate_hz',
            (v) => (v as num?)?.toDouble(),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'links': '_links',
        'bitDepth': 'bit_depth',
        'blockSize': 'block_size',
        'durationMs': 'duration_ms',
        'fileId': 'file_id',
        'sampleRateHz': 'sample_rate_hz',
      },
    );

Map<String, dynamic> _$AssetAudioResponseToJson(AssetAudioResponse instance) =>
    <String, dynamic>{
      '_links': instance.links.toJson(),
      'bit_depth': ?instance.bitDepth,
      'block_size': ?instance.blockSize,
      'codec': instance.codec,
      'duration_ms': ?instance.durationMs,
      'file_id': instance.fileId,
      'id': instance.id,
      'name': instance.name,
      'sample_rate_hz': ?instance.sampleRateHz,
    };
