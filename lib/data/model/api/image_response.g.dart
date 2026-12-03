// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'image_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ImageResponseCWProxy {
  ImageResponse links(ImageLinks links);

  ImageResponse createdDate(DateTime createdDate);

  ImageResponse fileId(int fileId);

  ImageResponse heightPx(int heightPx);

  ImageResponse id(int id);

  ImageResponse name(String name);

  ImageResponse orientation(Orientation orientation);

  ImageResponse widthPx(int widthPx);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ImageResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ImageResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  ImageResponse call({
    ImageLinks links,
    DateTime createdDate,
    int fileId,
    int heightPx,
    int id,
    String name,
    Orientation orientation,
    int widthPx,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfImageResponse.copyWith(...)` or call `instanceOfImageResponse.copyWith.fieldName(value)` for a single field.
class _$ImageResponseCWProxyImpl implements _$ImageResponseCWProxy {
  const _$ImageResponseCWProxyImpl(this._value);

  final ImageResponse _value;

  @override
  ImageResponse links(ImageLinks links) => call(links: links);

  @override
  ImageResponse createdDate(DateTime createdDate) =>
      call(createdDate: createdDate);

  @override
  ImageResponse fileId(int fileId) => call(fileId: fileId);

  @override
  ImageResponse heightPx(int heightPx) => call(heightPx: heightPx);

  @override
  ImageResponse id(int id) => call(id: id);

  @override
  ImageResponse name(String name) => call(name: name);

  @override
  ImageResponse orientation(Orientation orientation) =>
      call(orientation: orientation);

  @override
  ImageResponse widthPx(int widthPx) => call(widthPx: widthPx);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ImageResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ImageResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ImageResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? createdDate = const $CopyWithPlaceholder(),
    Object? fileId = const $CopyWithPlaceholder(),
    Object? heightPx = const $CopyWithPlaceholder(),
    Object? id = const $CopyWithPlaceholder(),
    Object? name = const $CopyWithPlaceholder(),
    Object? orientation = const $CopyWithPlaceholder(),
    Object? widthPx = const $CopyWithPlaceholder(),
  }) {
    return ImageResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as ImageLinks,
      createdDate:
          createdDate == const $CopyWithPlaceholder() || createdDate == null
          ? _value.createdDate
          // ignore: cast_nullable_to_non_nullable
          : createdDate as DateTime,
      fileId: fileId == const $CopyWithPlaceholder() || fileId == null
          ? _value.fileId
          // ignore: cast_nullable_to_non_nullable
          : fileId as int,
      heightPx: heightPx == const $CopyWithPlaceholder() || heightPx == null
          ? _value.heightPx
          // ignore: cast_nullable_to_non_nullable
          : heightPx as int,
      id: id == const $CopyWithPlaceholder() || id == null
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as int,
      name: name == const $CopyWithPlaceholder() || name == null
          ? _value.name
          // ignore: cast_nullable_to_non_nullable
          : name as String,
      orientation:
          orientation == const $CopyWithPlaceholder() || orientation == null
          ? _value.orientation
          // ignore: cast_nullable_to_non_nullable
          : orientation as Orientation,
      widthPx: widthPx == const $CopyWithPlaceholder() || widthPx == null
          ? _value.widthPx
          // ignore: cast_nullable_to_non_nullable
          : widthPx as int,
    );
  }
}

extension $ImageResponseCopyWith on ImageResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfImageResponse.copyWith(...)` or `instanceOfImageResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ImageResponseCWProxy get copyWith => _$ImageResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ImageResponse _$ImageResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'ImageResponse',
      json,
      ($checkedConvert) {
        $checkKeys(
          json,
          requiredKeys: const [
            '_links',
            'created_date',
            'file_id',
            'height_px',
            'id',
            'name',
            'orientation',
            'width_px',
          ],
        );
        final val = ImageResponse(
          links: $checkedConvert(
            '_links',
            (v) => ImageLinks.fromJson(v as Map<String, dynamic>),
          ),
          createdDate: $checkedConvert(
            'created_date',
            (v) => DateTime.parse(v as String),
          ),
          fileId: $checkedConvert('file_id', (v) => (v as num).toInt()),
          heightPx: $checkedConvert('height_px', (v) => (v as num).toInt()),
          id: $checkedConvert('id', (v) => (v as num).toInt()),
          name: $checkedConvert('name', (v) => v as String),
          orientation: $checkedConvert(
            'orientation',
            (v) => $enumDecode(
              _$OrientationEnumMap,
              v,
              unknownValue: Orientation.unknownDefaultOpenApi,
            ),
          ),
          widthPx: $checkedConvert('width_px', (v) => (v as num).toInt()),
        );
        return val;
      },
      fieldKeyMap: const {
        'links': '_links',
        'createdDate': 'created_date',
        'fileId': 'file_id',
        'heightPx': 'height_px',
        'widthPx': 'width_px',
      },
    );

Map<String, dynamic> _$ImageResponseToJson(ImageResponse instance) =>
    <String, dynamic>{
      '_links': instance.links.toJson(),
      'created_date': instance.createdDate.toIso8601String(),
      'file_id': instance.fileId,
      'height_px': instance.heightPx,
      'id': instance.id,
      'name': instance.name,
      'orientation': _$OrientationEnumMap[instance.orientation]!,
      'width_px': instance.widthPx,
    };

const _$OrientationEnumMap = {
  Orientation.LANDSCAPE: 'LANDSCAPE',
  Orientation.PORTRAIT: 'PORTRAIT',
  Orientation.SQUARE: 'SQUARE',
  Orientation.unknownDefaultOpenApi: 'unknown_default_open_api',
};
