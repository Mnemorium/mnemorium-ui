// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_upload_complete_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PostUploadCompleteResponseCWProxy {
  PostUploadCompleteResponse links(UploadCompleteLinks links);

  PostUploadCompleteResponse isFinished(bool isFinished);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PostUploadCompleteResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PostUploadCompleteResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  PostUploadCompleteResponse call({UploadCompleteLinks links, bool isFinished});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPostUploadCompleteResponse.copyWith(...)` or call `instanceOfPostUploadCompleteResponse.copyWith.fieldName(value)` for a single field.
class _$PostUploadCompleteResponseCWProxyImpl
    implements _$PostUploadCompleteResponseCWProxy {
  const _$PostUploadCompleteResponseCWProxyImpl(this._value);

  final PostUploadCompleteResponse _value;

  @override
  PostUploadCompleteResponse links(UploadCompleteLinks links) =>
      call(links: links);

  @override
  PostUploadCompleteResponse isFinished(bool isFinished) =>
      call(isFinished: isFinished);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `PostUploadCompleteResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PostUploadCompleteResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  PostUploadCompleteResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? isFinished = const $CopyWithPlaceholder(),
  }) {
    return PostUploadCompleteResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as UploadCompleteLinks,
      isFinished:
          isFinished == const $CopyWithPlaceholder() || isFinished == null
          ? _value.isFinished
          // ignore: cast_nullable_to_non_nullable
          : isFinished as bool,
    );
  }
}

extension $PostUploadCompleteResponseCopyWith on PostUploadCompleteResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPostUploadCompleteResponse.copyWith(...)` or `instanceOfPostUploadCompleteResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PostUploadCompleteResponseCWProxy get copyWith =>
      _$PostUploadCompleteResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostUploadCompleteResponse _$PostUploadCompleteResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PostUploadCompleteResponse', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['_links', 'is_finished']);
  final val = PostUploadCompleteResponse(
    links: $checkedConvert(
      '_links',
      (v) => UploadCompleteLinks.fromJson(v as Map<String, dynamic>),
    ),
    isFinished: $checkedConvert('is_finished', (v) => v as bool),
  );
  return val;
}, fieldKeyMap: const {'links': '_links', 'isFinished': 'is_finished'});

Map<String, dynamic> _$PostUploadCompleteResponseToJson(
  PostUploadCompleteResponse instance,
) => <String, dynamic>{
  '_links': instance.links.toJson(),
  'is_finished': instance.isFinished,
};
