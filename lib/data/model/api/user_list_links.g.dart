// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_list_links.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$UserListLinksCWProxy {
  UserListLinks search(Link search);

  UserListLinks self(Link self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `UserListLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// UserListLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  UserListLinks call({Link search, Link self});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfUserListLinks.copyWith(...)` or call `instanceOfUserListLinks.copyWith.fieldName(value)` for a single field.
class _$UserListLinksCWProxyImpl implements _$UserListLinksCWProxy {
  const _$UserListLinksCWProxyImpl(this._value);

  final UserListLinks _value;

  @override
  UserListLinks search(Link search) => call(search: search);

  @override
  UserListLinks self(Link self) => call(self: self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `UserListLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// UserListLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  UserListLinks call({
    Object? search = const $CopyWithPlaceholder(),
    Object? self = const $CopyWithPlaceholder(),
  }) {
    return UserListLinks(
      search: search == const $CopyWithPlaceholder() || search == null
          ? _value.search
          // ignore: cast_nullable_to_non_nullable
          : search as Link,
      self: self == const $CopyWithPlaceholder() || self == null
          ? _value.self
          // ignore: cast_nullable_to_non_nullable
          : self as Link,
    );
  }
}

extension $UserListLinksCopyWith on UserListLinks {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfUserListLinks.copyWith(...)` or `instanceOfUserListLinks.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$UserListLinksCWProxy get copyWith => _$UserListLinksCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserListLinks _$UserListLinksFromJson(Map<String, dynamic> json) =>
    $checkedCreate('UserListLinks', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['search', 'self']);
      final val = UserListLinks(
        search: $checkedConvert(
          'search',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
        self: $checkedConvert(
          'self',
          (v) => Link.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$UserListLinksToJson(UserListLinks instance) =>
    <String, dynamic>{
      'search': instance.search.toJson(),
      'self': instance.self.toJson(),
    };
