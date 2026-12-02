// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resource_permission_body.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ResourcePermissionBodyCWProxy {
  ResourcePermissionBody links(SelfLinks links);

  ResourcePermissionBody address(ResourceBody address);

  ResourcePermissionBody grants(List<GrantBody> grants);

  ResourcePermissionBody ownerId(int? ownerId);

  ResourcePermissionBody visibility(VisibilityWire visibility);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ResourcePermissionBody(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ResourcePermissionBody(...).copyWith(id: 12, name: "My name")
  /// ```
  ResourcePermissionBody call({
    SelfLinks links,
    ResourceBody address,
    List<GrantBody> grants,
    int? ownerId,
    VisibilityWire visibility,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfResourcePermissionBody.copyWith(...)` or call `instanceOfResourcePermissionBody.copyWith.fieldName(value)` for a single field.
class _$ResourcePermissionBodyCWProxyImpl
    implements _$ResourcePermissionBodyCWProxy {
  const _$ResourcePermissionBodyCWProxyImpl(this._value);

  final ResourcePermissionBody _value;

  @override
  ResourcePermissionBody links(SelfLinks links) => call(links: links);

  @override
  ResourcePermissionBody address(ResourceBody address) =>
      call(address: address);

  @override
  ResourcePermissionBody grants(List<GrantBody> grants) => call(grants: grants);

  @override
  ResourcePermissionBody ownerId(int? ownerId) => call(ownerId: ownerId);

  @override
  ResourcePermissionBody visibility(VisibilityWire visibility) =>
      call(visibility: visibility);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `ResourcePermissionBody(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// ResourcePermissionBody(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  ResourcePermissionBody call({
    Object? links = const $CopyWithPlaceholder(),
    Object? address = const $CopyWithPlaceholder(),
    Object? grants = const $CopyWithPlaceholder(),
    Object? ownerId = const $CopyWithPlaceholder(),
    Object? visibility = const $CopyWithPlaceholder(),
  }) {
    return ResourcePermissionBody(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as SelfLinks,
      address: address == const $CopyWithPlaceholder() || address == null
          ? _value.address
          // ignore: cast_nullable_to_non_nullable
          : address as ResourceBody,
      grants: grants == const $CopyWithPlaceholder() || grants == null
          ? _value.grants
          // ignore: cast_nullable_to_non_nullable
          : grants as List<GrantBody>,
      ownerId: ownerId == const $CopyWithPlaceholder()
          ? _value.ownerId
          // ignore: cast_nullable_to_non_nullable
          : ownerId as int?,
      visibility:
          visibility == const $CopyWithPlaceholder() || visibility == null
          ? _value.visibility
          // ignore: cast_nullable_to_non_nullable
          : visibility as VisibilityWire,
    );
  }
}

extension $ResourcePermissionBodyCopyWith on ResourcePermissionBody {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfResourcePermissionBody.copyWith(...)` or `instanceOfResourcePermissionBody.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ResourcePermissionBodyCWProxy get copyWith =>
      _$ResourcePermissionBodyCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResourcePermissionBody _$ResourcePermissionBodyFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ResourcePermissionBody', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['_links', 'address', 'grants', 'visibility'],
  );
  final val = ResourcePermissionBody(
    links: $checkedConvert(
      '_links',
      (v) => SelfLinks.fromJson(v as Map<String, dynamic>),
    ),
    address: $checkedConvert(
      'address',
      (v) => ResourceBody.fromJson(v as Map<String, dynamic>),
    ),
    grants: $checkedConvert(
      'grants',
      (v) => (v as List<dynamic>)
          .map((e) => GrantBody.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    ownerId: $checkedConvert('owner_id', (v) => (v as num?)?.toInt()),
    visibility: $checkedConvert(
      'visibility',
      (v) => $enumDecode(
        _$VisibilityWireEnumMap,
        v,
        unknownValue: VisibilityWire.unknownDefaultOpenApi,
      ),
    ),
  );
  return val;
}, fieldKeyMap: const {'links': '_links', 'ownerId': 'owner_id'});

Map<String, dynamic> _$ResourcePermissionBodyToJson(
  ResourcePermissionBody instance,
) => <String, dynamic>{
  '_links': instance.links.toJson(),
  'address': instance.address.toJson(),
  'grants': instance.grants.map((e) => e.toJson()).toList(),
  'owner_id': ?instance.ownerId,
  'visibility': _$VisibilityWireEnumMap[instance.visibility]!,
};

const _$VisibilityWireEnumMap = {
  VisibilityWire.PRIVATE: 'PRIVATE',
  VisibilityWire.PUBLIC: 'PUBLIC',
  VisibilityWire.RESTRICTED: 'RESTRICTED',
  VisibilityWire.unknownDefaultOpenApi: 'unknown_default_open_api',
};
