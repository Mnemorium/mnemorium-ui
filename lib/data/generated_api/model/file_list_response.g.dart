// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_list_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$FileListResponseCWProxy {
  FileListResponse links(FileListLinks links);

  FileListResponse items(List<FileResponse> items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `FileListResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// FileListResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  FileListResponse call({FileListLinks links, List<FileResponse> items});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfFileListResponse.copyWith(...)` or call `instanceOfFileListResponse.copyWith.fieldName(value)` for a single field.
class _$FileListResponseCWProxyImpl implements _$FileListResponseCWProxy {
  const _$FileListResponseCWProxyImpl(this._value);

  final FileListResponse _value;

  @override
  FileListResponse links(FileListLinks links) => call(links: links);

  @override
  FileListResponse items(List<FileResponse> items) => call(items: items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `FileListResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// FileListResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  FileListResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? items = const $CopyWithPlaceholder(),
  }) {
    return FileListResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as FileListLinks,
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<FileResponse>,
    );
  }
}

extension $FileListResponseCopyWith on FileListResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfFileListResponse.copyWith(...)` or `instanceOfFileListResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$FileListResponseCWProxy get copyWith => _$FileListResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FileListResponse _$FileListResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('FileListResponse', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['_links', 'items']);
      final val = FileListResponse(
        links: $checkedConvert(
          '_links',
          (v) => FileListLinks.fromJson(v as Map<String, dynamic>),
        ),
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => FileResponse.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    }, fieldKeyMap: const {'links': '_links'});

Map<String, dynamic> _$FileListResponseToJson(FileListResponse instance) =>
    <String, dynamic>{
      '_links': instance.links.toJson(),
      'items': instance.items.map((e) => e.toJson()).toList(),
    };
