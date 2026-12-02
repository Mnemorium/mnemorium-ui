// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_candidate_list_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$VideoCandidateListResponseCWProxy {
  VideoCandidateListResponse links(SelfLinks links);

  VideoCandidateListResponse available(bool available);

  VideoCandidateListResponse items(List<VideoCandidateResponse> items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `VideoCandidateListResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VideoCandidateListResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  VideoCandidateListResponse call({
    SelfLinks links,
    bool available,
    List<VideoCandidateResponse> items,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfVideoCandidateListResponse.copyWith(...)` or call `instanceOfVideoCandidateListResponse.copyWith.fieldName(value)` for a single field.
class _$VideoCandidateListResponseCWProxyImpl
    implements _$VideoCandidateListResponseCWProxy {
  const _$VideoCandidateListResponseCWProxyImpl(this._value);

  final VideoCandidateListResponse _value;

  @override
  VideoCandidateListResponse links(SelfLinks links) => call(links: links);

  @override
  VideoCandidateListResponse available(bool available) =>
      call(available: available);

  @override
  VideoCandidateListResponse items(List<VideoCandidateResponse> items) =>
      call(items: items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `VideoCandidateListResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// VideoCandidateListResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  VideoCandidateListResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? available = const $CopyWithPlaceholder(),
    Object? items = const $CopyWithPlaceholder(),
  }) {
    return VideoCandidateListResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as SelfLinks,
      available: available == const $CopyWithPlaceholder() || available == null
          ? _value.available
          // ignore: cast_nullable_to_non_nullable
          : available as bool,
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<VideoCandidateResponse>,
    );
  }
}

extension $VideoCandidateListResponseCopyWith on VideoCandidateListResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfVideoCandidateListResponse.copyWith(...)` or `instanceOfVideoCandidateListResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$VideoCandidateListResponseCWProxy get copyWith =>
      _$VideoCandidateListResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VideoCandidateListResponse _$VideoCandidateListResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('VideoCandidateListResponse', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['_links', 'available', 'items']);
  final val = VideoCandidateListResponse(
    links: $checkedConvert(
      '_links',
      (v) => SelfLinks.fromJson(v as Map<String, dynamic>),
    ),
    available: $checkedConvert('available', (v) => v as bool),
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map(
            (e) => VideoCandidateResponse.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    ),
  );
  return val;
}, fieldKeyMap: const {'links': '_links'});

Map<String, dynamic> _$VideoCandidateListResponseToJson(
  VideoCandidateListResponse instance,
) => <String, dynamic>{
  '_links': instance.links.toJson(),
  'available': instance.available,
  'items': instance.items.map((e) => e.toJson()).toList(),
};
