// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grant_payload.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$GrantPayloadCWProxy {
  GrantPayload childKind(ChildKindWire? childKind);

  GrantPayload effect(GrantEffectWire effect);

  GrantPayload principal(PrincipalPayload principal);

  GrantPayload role(GrantRoleWire role);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `GrantPayload(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GrantPayload(...).copyWith(id: 12, name: "My name")
  /// ```
  GrantPayload call({
    ChildKindWire? childKind,
    GrantEffectWire effect,
    PrincipalPayload principal,
    GrantRoleWire role,
  });
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfGrantPayload.copyWith(...)` or call `instanceOfGrantPayload.copyWith.fieldName(value)` for a single field.
class _$GrantPayloadCWProxyImpl implements _$GrantPayloadCWProxy {
  const _$GrantPayloadCWProxyImpl(this._value);

  final GrantPayload _value;

  @override
  GrantPayload childKind(ChildKindWire? childKind) =>
      call(childKind: childKind);

  @override
  GrantPayload effect(GrantEffectWire effect) => call(effect: effect);

  @override
  GrantPayload principal(PrincipalPayload principal) =>
      call(principal: principal);

  @override
  GrantPayload role(GrantRoleWire role) => call(role: role);

  /// Creates a new instance with the provided field values.
  /// Omitted fields keep their values; explicit `null` clears nullable fields.
  /// The public API rejects `null` for non-nullable fields. To update a single field use `GrantPayload(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// GrantPayload(...).copyWith(id: 12, name: "My name")
  /// ```
  @override
  GrantPayload call({
    Object? childKind = const $CopyWithPlaceholder(),
    Object? effect = const $CopyWithPlaceholder(),
    Object? principal = const $CopyWithPlaceholder(),
    Object? role = const $CopyWithPlaceholder(),
  }) {
    return GrantPayload(
      childKind: childKind == const $CopyWithPlaceholder()
          ? _value.childKind
          // ignore: cast_nullable_to_non_nullable
          : childKind as ChildKindWire?,
      effect: effect == const $CopyWithPlaceholder() || effect == null
          ? _value.effect
          // ignore: cast_nullable_to_non_nullable
          : effect as GrantEffectWire,
      principal: principal == const $CopyWithPlaceholder() || principal == null
          ? _value.principal
          // ignore: cast_nullable_to_non_nullable
          : principal as PrincipalPayload,
      role: role == const $CopyWithPlaceholder() || role == null
          ? _value.role
          // ignore: cast_nullable_to_non_nullable
          : role as GrantRoleWire,
    );
  }
}

extension $GrantPayloadCopyWith on GrantPayload {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfGrantPayload.copyWith(...)` or `instanceOfGrantPayload.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$GrantPayloadCWProxy get copyWith => _$GrantPayloadCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GrantPayload _$GrantPayloadFromJson(Map<String, dynamic> json) =>
    $checkedCreate('GrantPayload', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['effect', 'principal', 'role']);
      final val = GrantPayload(
        childKind: $checkedConvert(
          'child_kind',
          (v) => $enumDecodeNullable(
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
        principal: $checkedConvert(
          'principal',
          (v) => PrincipalPayload.fromJson(v as Map<String, dynamic>),
        ),
        role: $checkedConvert(
          'role',
          (v) => $enumDecode(
            _$GrantRoleWireEnumMap,
            v,
            unknownValue: GrantRoleWire.unknownDefaultOpenApi,
          ),
        ),
      );
      return val;
    }, fieldKeyMap: const {'childKind': 'child_kind'});

Map<String, dynamic> _$GrantPayloadToJson(GrantPayload instance) =>
    <String, dynamic>{
      'child_kind': ?_$ChildKindWireEnumMap[instance.childKind],
      'effect': _$GrantEffectWireEnumMap[instance.effect]!,
      'principal': instance.principal.toJson(),
      'role': _$GrantRoleWireEnumMap[instance.role]!,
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

const _$GrantRoleWireEnumMap = {
  GrantRoleWire.CONTRIBUTOR: 'CONTRIBUTOR',
  GrantRoleWire.DOWNLOADER: 'DOWNLOADER',
  GrantRoleWire.EDITOR: 'EDITOR',
  GrantRoleWire.MANAGER: 'MANAGER',
  GrantRoleWire.VIEWER: 'VIEWER',
  GrantRoleWire.unknownDefaultOpenApi: 'unknown_default_open_api',
};
