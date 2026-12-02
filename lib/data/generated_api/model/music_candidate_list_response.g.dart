// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'music_candidate_list_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MusicCandidateListResponseCWProxy {
  MusicCandidateListResponse links(SelfLinks links);

  MusicCandidateListResponse available(bool available);

  MusicCandidateListResponse items(List<MusicCandidateResponse> items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicCandidateListResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicCandidateListResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  MusicCandidateListResponse call({
    SelfLinks links,
    bool available,
    List<MusicCandidateResponse> items,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMusicCandidateListResponse.copyWith(...)` or call `instanceOfMusicCandidateListResponse.copyWith.fieldName(value)` for a single field.
class _$MusicCandidateListResponseCWProxyImpl
    implements _$MusicCandidateListResponseCWProxy {
  const _$MusicCandidateListResponseCWProxyImpl(this._value);

  final MusicCandidateListResponse _value;

  @override
  MusicCandidateListResponse links(SelfLinks links) => call(links: links);

  @override
  MusicCandidateListResponse available(bool available) =>
      call(available: available);

  @override
  MusicCandidateListResponse items(List<MusicCandidateResponse> items) =>
      call(items: items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicCandidateListResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicCandidateListResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MusicCandidateListResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? available = const $CopyWithPlaceholder(),
    Object? items = const $CopyWithPlaceholder(),
  }) {
    return MusicCandidateListResponse(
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
          : items as List<MusicCandidateResponse>,
    );
  }
}

extension $MusicCandidateListResponseCopyWith on MusicCandidateListResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMusicCandidateListResponse.copyWith(...)` or `instanceOfMusicCandidateListResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MusicCandidateListResponseCWProxy get copyWith =>
      _$MusicCandidateListResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MusicCandidateListResponse _$MusicCandidateListResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MusicCandidateListResponse', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['_links', 'available', 'items']);
  final val = MusicCandidateListResponse(
    links: $checkedConvert(
      '_links',
      (v) => SelfLinks.fromJson(v as Map<String, dynamic>),
    ),
    available: $checkedConvert('available', (v) => v as bool),
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map(
            (e) => MusicCandidateResponse.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    ),
  );
  return val;
}, fieldKeyMap: const {'links': '_links'});

Map<String, dynamic> _$MusicCandidateListResponseToJson(
  MusicCandidateListResponse instance,
) => <String, dynamic>{
  '_links': instance.links.toJson(),
  'available': instance.available,
  'items': instance.items.map((e) => e.toJson()).toList(),
};
