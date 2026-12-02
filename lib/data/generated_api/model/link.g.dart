// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'link.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$LinkCWProxy {
  Link href(String href);

  Link templated(bool? templated);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `Link(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// Link(...).copyWith(id: 12, name: "My name")
  /// ```
  Link call({String href, bool? templated});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfLink.copyWith(...)` or call `instanceOfLink.copyWith.fieldName(value)` for a single field.
class _$LinkCWProxyImpl implements _$LinkCWProxy {
  const _$LinkCWProxyImpl(this._value);

  final Link _value;

  @override
  Link href(String href) => call(href: href);

  @override
  Link templated(bool? templated) => call(templated: templated);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `Link(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// Link(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  Link call({
    Object? href = const $CopyWithPlaceholder(),
    Object? templated = const $CopyWithPlaceholder(),
  }) {
    return Link(
      href: href == const $CopyWithPlaceholder() || href == null
          ? _value.href
          // ignore: cast_nullable_to_non_nullable
          : href as String,
      templated: templated == const $CopyWithPlaceholder()
          ? _value.templated
          // ignore: cast_nullable_to_non_nullable
          : templated as bool?,
    );
  }
}

extension $LinkCopyWith on Link {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfLink.copyWith(...)` or `instanceOfLink.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$LinkCWProxy get copyWith => _$LinkCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Link _$LinkFromJson(Map<String, dynamic> json) =>
    $checkedCreate('Link', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['href']);
      final val = Link(
        href: $checkedConvert('href', (v) => v as String),
        templated: $checkedConvert('templated', (v) => v as bool?),
      );
      return val;
    });

Map<String, dynamic> _$LinkToJson(Link instance) => <String, dynamic>{
  'href': instance.href,
  'templated': ?instance.templated,
};
