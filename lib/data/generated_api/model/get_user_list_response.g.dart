// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_user_list_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$GetUserListResponseCWProxy {
  GetUserListResponse links(UserListLinks links);

  GetUserListResponse items(List<GetUserResponse> items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `GetUserListResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GetUserListResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  GetUserListResponse call({UserListLinks links, List<GetUserResponse> items});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfGetUserListResponse.copyWith(...)` or call `instanceOfGetUserListResponse.copyWith.fieldName(value)` for a single field.
class _$GetUserListResponseCWProxyImpl implements _$GetUserListResponseCWProxy {
  const _$GetUserListResponseCWProxyImpl(this._value);

  final GetUserListResponse _value;

  @override
  GetUserListResponse links(UserListLinks links) => call(links: links);

  @override
  GetUserListResponse items(List<GetUserResponse> items) => call(items: items);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `GetUserListResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GetUserListResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  GetUserListResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? items = const $CopyWithPlaceholder(),
  }) {
    return GetUserListResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as UserListLinks,
      items: items == const $CopyWithPlaceholder() || items == null
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<GetUserResponse>,
    );
  }
}

extension $GetUserListResponseCopyWith on GetUserListResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfGetUserListResponse.copyWith(...)` or `instanceOfGetUserListResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$GetUserListResponseCWProxy get copyWith =>
      _$GetUserListResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetUserListResponse _$GetUserListResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('GetUserListResponse', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['_links', 'items']);
      final val = GetUserListResponse(
        links: $checkedConvert(
          '_links',
          (v) => UserListLinks.fromJson(v as Map<String, dynamic>),
        ),
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => GetUserResponse.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    }, fieldKeyMap: const {'links': '_links'});

Map<String, dynamic> _$GetUserListResponseToJson(
  GetUserListResponse instance,
) => <String, dynamic>{
  '_links': instance.links.toJson(),
  'items': instance.items.map((e) => e.toJson()).toList(),
};
