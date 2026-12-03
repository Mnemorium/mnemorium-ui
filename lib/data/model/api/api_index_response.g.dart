// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_index_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ApiIndexResponseCWProxy {
  ApiIndexResponse links(ApiIndexLinks links);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ApiIndexResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ApiIndexResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  ApiIndexResponse call({ApiIndexLinks links});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfApiIndexResponse.copyWith(...)` or call `instanceOfApiIndexResponse.copyWith.fieldName(value)` for a single field.
class _$ApiIndexResponseCWProxyImpl implements _$ApiIndexResponseCWProxy {
  const _$ApiIndexResponseCWProxyImpl(this._value);

  final ApiIndexResponse _value;

  @override
  ApiIndexResponse links(ApiIndexLinks links) => call(links: links);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ApiIndexResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ApiIndexResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ApiIndexResponse call({Object? links = const $CopyWithPlaceholder()}) {
    return ApiIndexResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as ApiIndexLinks,
    );
  }
}

extension $ApiIndexResponseCopyWith on ApiIndexResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfApiIndexResponse.copyWith(...)` or `instanceOfApiIndexResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ApiIndexResponseCWProxy get copyWith => _$ApiIndexResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiIndexResponse _$ApiIndexResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ApiIndexResponse', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['_links']);
      final val = ApiIndexResponse(
        links: $checkedConvert(
          '_links',
          (v) => ApiIndexLinks.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    }, fieldKeyMap: const {'links': '_links'});

Map<String, dynamic> _$ApiIndexResponseToJson(ApiIndexResponse instance) =>
    <String, dynamic>{'_links': instance.links.toJson()};
