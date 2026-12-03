// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grant_body.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$GrantBodyCWProxy {
  GrantBody links(SelfLinks links);

  GrantBody address(ResourceBody address);

  GrantBody childKind(ChildKindWire childKind);

  GrantBody effect(GrantEffectWire effect);

  GrantBody grantId(int? grantId);

  GrantBody principal(PrincipalBody? principal);

  GrantBody role(ResourceRoleWire role);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `GrantBody(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GrantBody(...).copyWith(id: 12, name: "My name")
  /// ```
  GrantBody call({
    SelfLinks links,
    ResourceBody address,
    ChildKindWire childKind,
    GrantEffectWire effect,
    int? grantId,
    PrincipalBody? principal,
    ResourceRoleWire role,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfGrantBody.copyWith(...)` or call `instanceOfGrantBody.copyWith.fieldName(value)` for a single field.
class _$GrantBodyCWProxyImpl implements _$GrantBodyCWProxy {
  const _$GrantBodyCWProxyImpl(this._value);

  final GrantBody _value;

  @override
  GrantBody links(SelfLinks links) => call(links: links);

  @override
  GrantBody address(ResourceBody address) => call(address: address);

  @override
  GrantBody childKind(ChildKindWire childKind) => call(childKind: childKind);

  @override
  GrantBody effect(GrantEffectWire effect) => call(effect: effect);

  @override
  GrantBody grantId(int? grantId) => call(grantId: grantId);

  @override
  GrantBody principal(PrincipalBody? principal) => call(principal: principal);

  @override
  GrantBody role(ResourceRoleWire role) => call(role: role);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `GrantBody(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GrantBody(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  GrantBody call({
    Object? links = const $CopyWithPlaceholder(),
    Object? address = const $CopyWithPlaceholder(),
    Object? childKind = const $CopyWithPlaceholder(),
    Object? effect = const $CopyWithPlaceholder(),
    Object? grantId = const $CopyWithPlaceholder(),
    Object? principal = const $CopyWithPlaceholder(),
    Object? role = const $CopyWithPlaceholder(),
  }) {
    return GrantBody(
      links: links == const $CopyWithPlaceholder() || links == null
          ? _value.links
          // ignore: cast_nullable_to_non_nullable
          : links as SelfLinks,
      address: address == const $CopyWithPlaceholder() || address == null
          ? _value.address
          // ignore: cast_nullable_to_non_nullable
          : address as ResourceBody,
      childKind: childKind == const $CopyWithPlaceholder() || childKind == null
          ? _value.childKind
          // ignore: cast_nullable_to_non_nullable
          : childKind as ChildKindWire,
      effect: effect == const $CopyWithPlaceholder() || effect == null
          ? _value.effect
          // ignore: cast_nullable_to_non_nullable
          : effect as GrantEffectWire,
      grantId: grantId == const $CopyWithPlaceholder()
          ? _value.grantId
          // ignore: cast_nullable_to_non_nullable
          : grantId as int?,
      principal: principal == const $CopyWithPlaceholder()
          ? _value.principal
          // ignore: cast_nullable_to_non_nullable
          : principal as PrincipalBody?,
      role: role == const $CopyWithPlaceholder() || role == null
          ? _value.role
          // ignore: cast_nullable_to_non_nullable
          : role as ResourceRoleWire,
    );
  }
}

extension $GrantBodyCopyWith on GrantBody {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfGrantBody.copyWith(...)` or `instanceOfGrantBody.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$GrantBodyCWProxy get copyWith => _$GrantBodyCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GrantBody _$GrantBodyFromJson(Map<String, dynamic> json) => $checkedCreate(
  'GrantBody',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const ['_links', 'address', 'child_kind', 'effect', 'role'],
    );
    final val = GrantBody(
      links: $checkedConvert(
        '_links',
        (v) => SelfLinks.fromJson(v as Map<String, dynamic>),
      ),
      address: $checkedConvert(
        'address',
        (v) => ResourceBody.fromJson(v as Map<String, dynamic>),
      ),
      childKind: $checkedConvert(
        'child_kind',
        (v) => $enumDecode(
          _$ChildKindWireEnumMap,
          v,
          unknownValue: ChildKindWire.unknownDefaultOpenApi,
        ),
      ),
      effect: $checkedConvert(
        'effect',
        (v) => $enumDecode(
          _$GrantEffectWireEnumMap,
          v,
          unknownValue: GrantEffectWire.unknownDefaultOpenApi,
        ),
      ),
      grantId: $checkedConvert('grant_id', (v) => (v as num?)?.toInt()),
      principal: $checkedConvert(
        'principal',
        (v) => v == null
            ? null
            : PrincipalBody.fromJson(v as Map<String, dynamic>),
      ),
      role: $checkedConvert(
        'role',
        (v) => $enumDecode(
          _$ResourceRoleWireEnumMap,
          v,
          unknownValue: ResourceRoleWire.unknownDefaultOpenApi,
        ),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'links': '_links',
    'childKind': 'child_kind',
    'grantId': 'grant_id',
  },
);

Map<String, dynamic> _$GrantBodyToJson(GrantBody instance) => <String, dynamic>{
  '_links': instance.links.toJson(),
  'address': instance.address.toJson(),
  'child_kind': _$ChildKindWireEnumMap[instance.childKind]!,
  'effect': _$GrantEffectWireEnumMap[instance.effect]!,
  'grant_id': ?instance.grantId,
  'principal': ?instance.principal?.toJson(),
  'role': _$ResourceRoleWireEnumMap[instance.role]!,
};

const _$ChildKindWireEnumMap = {
  ChildKindWire.ALL: 'ALL',
  ChildKindWire.AUDIO: 'AUDIO',
  ChildKindWire.EPISODE: 'EPISODE',
  ChildKindWire.FILE: 'FILE',
  ChildKindWire.GALLERY: 'GALLERY',
  ChildKindWire.GALLERY_ITEM: 'GALLERY_ITEM',
  ChildKindWire.IMAGE: 'IMAGE',
  ChildKindWire.MOVIE: 'MOVIE',
  ChildKindWire.MUSIC_ALBUM: 'MUSIC_ALBUM',
  ChildKindWire.MUSIC_GROUP: 'MUSIC_GROUP',
  ChildKindWire.MUSIC_MEDIUM: 'MUSIC_MEDIUM',
  ChildKindWire.MUSIC_PLAYLIST: 'MUSIC_PLAYLIST',
  ChildKindWire.MUSIC_RECORDING: 'MUSIC_RECORDING',
  ChildKindWire.SEASON: 'SEASON',
  ChildKindWire.SERIES: 'SERIES',
  ChildKindWire.UPLOAD: 'UPLOAD',
  ChildKindWire.USER: 'USER',
  ChildKindWire.VIDEO: 'VIDEO',
  ChildKindWire.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$GrantEffectWireEnumMap = {
  GrantEffectWire.ALLOW: 'ALLOW',
  GrantEffectWire.DENY: 'DENY',
  GrantEffectWire.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$ResourceRoleWireEnumMap = {
  ResourceRoleWire.CONTRIBUTOR: 'CONTRIBUTOR',
  ResourceRoleWire.DOWNLOADER: 'DOWNLOADER',
  ResourceRoleWire.EDITOR: 'EDITOR',
  ResourceRoleWire.MANAGER: 'MANAGER',
  ResourceRoleWire.OWNER: 'OWNER',
  ResourceRoleWire.VIEWER: 'VIEWER',
  ResourceRoleWire.unknownDefaultOpenApi: 'unknown_default_open_api',
};
