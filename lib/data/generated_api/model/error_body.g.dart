// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_body.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ErrorBodyCWProxy {
  ErrorBody links(SelfLinks links);

  ErrorBody error(String error);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ErrorBody(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ErrorBody(...).copyWith(id: 12, name: "My name")
  /// ```
  ErrorBody call({SelfLinks links, String error});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfErrorBody.copyWith(...)` or call `instanceOfErrorBody.copyWith.fieldName(value)` for a single field.
class _$ErrorBodyCWProxyImpl implements _$ErrorBodyCWProxy {
  const _$ErrorBodyCWProxyImpl(this._value);

  final ErrorBody _value;

  @override
  ErrorBody links(SelfLinks links) => call(links: links);

  @override
  ErrorBody error(String error) => call(error: error);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ErrorBody(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ErrorBody(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ErrorBody call({
    Object? links = const $CopyWithPlaceholder(),
    Object? error = const $CopyWithPlaceholder(),
  }) {
    return ErrorBody(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as SelfLinks,
      error: error == const $CopyWithPlaceholder() || error == null
          ? _value.error
          // ignore: cast_nullable_to_non_nullable
          : error as String,
    );
  }
}

extension $ErrorBodyCopyWith on ErrorBody {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfErrorBody.copyWith(...)` or `instanceOfErrorBody.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ErrorBodyCWProxy get copyWith => _$ErrorBodyCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ErrorBody _$ErrorBodyFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ErrorBody', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['_links', 'error']);
      final val = ErrorBody(
        links: $checkedConvert(
          '_links',
          (v) => SelfLinks.fromJson(v as Map<String, dynamic>),
        ),
        error: $checkedConvert('error', (v) => v as String),
      );
      return val;
    }, fieldKeyMap: const {'links': '_links'});

Map<String, dynamic> _$ErrorBodyToJson(ErrorBody instance) => <String, dynamic>{
  '_links': instance.links.toJson(),
  'error': instance.error,
};
