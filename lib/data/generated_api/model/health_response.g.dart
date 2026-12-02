// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$HealthResponseCWProxy {
  HealthResponse links(SelfLinks links);

  HealthResponse status(String status);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `HealthResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// HealthResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  HealthResponse call({SelfLinks links, String status});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfHealthResponse.copyWith(...)` or call `instanceOfHealthResponse.copyWith.fieldName(value)` for a single field.
class _$HealthResponseCWProxyImpl implements _$HealthResponseCWProxy {
  const _$HealthResponseCWProxyImpl(this._value);

  final HealthResponse _value;

  @override
  HealthResponse links(SelfLinks links) => call(links: links);

  @override
  HealthResponse status(String status) => call(status: status);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `HealthResponse(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// HealthResponse(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  HealthResponse call({
    Object? links = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
  }) {
    return HealthResponse(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as SelfLinks,
      status: status == const $CopyWithPlaceholder() || status == null
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as String,
    );
  }
}

extension $HealthResponseCopyWith on HealthResponse {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfHealthResponse.copyWith(...)` or `instanceOfHealthResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$HealthResponseCWProxy get copyWith => _$HealthResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HealthResponse _$HealthResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('HealthResponse', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['_links', 'status']);
      final val = HealthResponse(
        links: $checkedConvert(
          '_links',
          (v) => SelfLinks.fromJson(v as Map<String, dynamic>),
        ),
        status: $checkedConvert('status', (v) => v as String),
      );
      return val;
    }, fieldKeyMap: const {'links': '_links'});

Map<String, dynamic> _$HealthResponseToJson(HealthResponse instance) =>
    <String, dynamic>{
      '_links': instance.links.toJson(),
      'status': instance.status,
    };
