// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'music_group_list_links.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MusicGroupListLinksCWProxy {
  MusicGroupListLinks next(Link? next);

  MusicGroupListLinks prev(Link? prev);

  MusicGroupListLinks search(Link search);

  MusicGroupListLinks self(Link self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicGroupListLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicGroupListLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  MusicGroupListLinks call({Link? next, Link? prev, Link search, Link self});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMusicGroupListLinks.copyWith(...)` or call `instanceOfMusicGroupListLinks.copyWith.fieldName(value)` for a single field.
class _$MusicGroupListLinksCWProxyImpl implements _$MusicGroupListLinksCWProxy {
  const _$MusicGroupListLinksCWProxyImpl(this._value);

  final MusicGroupListLinks _value;

  @override
  MusicGroupListLinks next(Link? next) => call(next: next);

  @override
  MusicGroupListLinks prev(Link? prev) => call(prev: prev);

  @override
  MusicGroupListLinks search(Link search) => call(search: search);

  @override
  MusicGroupListLinks self(Link self) => call(self: self);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `MusicGroupListLinks(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MusicGroupListLinks(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  MusicGroupListLinks call({
    Object? next = const $CopyWithPlaceholder(),
    Object? prev = const $CopyWithPlaceholder(),
    Object? search = const $CopyWithPlaceholder(),
    Object? self = const $CopyWithPlaceholder(),
  }) {
    return MusicGroupListLinks(
      next: next == const $CopyWithPlaceholder()
          ? _value.next
          // ignore: cast_nullable_to_non_nullable
          : next as Link?,
      prev: prev == const $CopyWithPlaceholder()
          ? _value.prev
          // ignore: cast_nullable_to_non_nullable
          : prev as Link?,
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

extension $MusicGroupListLinksCopyWith on MusicGroupListLinks {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMusicGroupListLinks.copyWith(...)` or `instanceOfMusicGroupListLinks.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MusicGroupListLinksCWProxy get copyWith =>
      _$MusicGroupListLinksCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MusicGroupListLinks _$MusicGroupListLinksFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MusicGroupListLinks', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['search', 'self']);
      final val = MusicGroupListLinks(
        next: $checkedConvert(
          'next',
          (v) => v == null ? null : Link.fromJson(v as Map<String, dynamic>),
        ),
        prev: $checkedConvert(
          'prev',
          (v) => v == null ? null : Link.fromJson(v as Map<String, dynamic>),
        ),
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

Map<String, dynamic> _$MusicGroupListLinksToJson(
  MusicGroupListLinks instance,
) => <String, dynamic>{
  'next': ?instance.next?.toJson(),
  'prev': ?instance.prev?.toJson(),
  'search': instance.search.toJson(),
  'self': instance.self.toJson(),
};
