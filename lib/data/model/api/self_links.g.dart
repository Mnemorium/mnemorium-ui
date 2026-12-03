// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'self_links.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SelfLinksCWProxy {
  SelfLinks self(Link self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SelfLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SelfLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  SelfLinks call({Link self});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSelfLinks.copyWith(...)` or call `instanceOfSelfLinks.copyWith.fieldName(value)` for a single field.
class _$SelfLinksCWProxyImpl implements _$SelfLinksCWProxy {
  const _$SelfLinksCWProxyImpl(this._value);

  final SelfLinks _value;

  @override
  SelfLinks self(Link self) => call(self: self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `SelfLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SelfLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  SelfLinks call({Object? self = const $CopyWithPlaceholder()}) {
    return SelfLinks(
      self: self == const $CopyWithPlaceholder() || self == null
          ? _value.self
          // ignore: cast_nullable_to_non_nullable
          : self as Link,
    );
  }
}

extension $SelfLinksCopyWith on SelfLinks {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSelfLinks.copyWith(...)` or `instanceOfSelfLinks.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SelfLinksCWProxy get copyWith => _$SelfLinksCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SelfLinks _$SelfLinksFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SelfLinks', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['self']);
      final val = SelfLinks(
        self: $checkedConvert(
          'self',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$SelfLinksToJson(SelfLinks instance) => <String, dynamic>{
  'self': instance.self.toJson(),
};
