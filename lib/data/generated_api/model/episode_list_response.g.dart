// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'episode_list_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$EpisodeListResponseCWProxy {
  EpisodeListResponse links(SelfLinks links);

  EpisodeListResponse items(List<EpisodeResponse> items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `EpisodeListResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// EpisodeListResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  EpisodeListResponse call({SelfLinks links, List<EpisodeResponse> items});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfEpisodeListResponse.copyWith(...)` or call `instanceOfEpisodeListResponse.copyWith.fieldName(value)` for a single field.
class _$EpisodeListResponseCWProxyImpl implements _$EpisodeListResponseCWProxy {
  const _$EpisodeListResponseCWProxyImpl(this._value);

  final EpisodeListResponse _value;

  @override
  EpisodeListResponse links(SelfLinks links) => call(links: links);

  @override
  EpisodeListResponse items(List<EpisodeResponse> items) => call(items: items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `EpisodeListResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// EpisodeListResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  EpisodeListResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? items = const $CopyWithPlaceholder(),
  }) {
    return EpisodeListResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as SelfLinks,
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<EpisodeResponse>,
    );
  }
}

extension $EpisodeListResponseCopyWith on EpisodeListResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfEpisodeListResponse.copyWith(...)` or `instanceOfEpisodeListResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$EpisodeListResponseCWProxy get copyWith =>
      _$EpisodeListResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EpisodeListResponse _$EpisodeListResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('EpisodeListResponse', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['_links', 'items']);
      final val = EpisodeListResponse(
        links: $checkedConvert(
          '_links',
          (v) => SelfLinks.fromJson(v as Map<String, dynamic>),
        ),
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => EpisodeResponse.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    }, fieldKeyMap: const {'links': '_links'});

Map<String, dynamic> _$EpisodeListResponseToJson(
  EpisodeListResponse instance,
) => <String, dynamic>{
  '_links': instance.links.toJson(),
  'items': instance.items.map((e) => e.toJson()).toList(),
};
