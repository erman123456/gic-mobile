// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_nft_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MyNftEntity _$MyNftEntityFromJson(Map<String, dynamic> json) => MyNftEntity(
      id: json['id'] as int,
      mmId: json['mm_id'] as int,
      shares: json['shares'] as String,
      edition: json['edition'] as String,
      image: json['image'] as String,
      name: json['name'] as String,
      batch: ItemEntity.fromJson(json['batch'] as Map<String, dynamic>),
      rarity: NftRarityEntity.fromJson(json['rarity'] as Map<String, dynamic>),
      isRarityNormal: json['is_rarity_normal'] as bool,
      attributes: (json['attributes'] as List<dynamic>)
          .map((e) => TraitEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      accountType:
          ItemEntity.fromJson(json['account_type'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MyNftEntityToJson(MyNftEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'mm_id': instance.mmId,
      'shares': instance.shares,
      'edition': instance.edition,
      'image': instance.image,
      'name': instance.name,
      'is_rarity_normal': instance.isRarityNormal,
      'batch': instance.batch.toJson(),
      'rarity': instance.rarity.toJson(),
      'account_type': instance.accountType.toJson(),
      'attributes': instance.attributes.map((e) => e.toJson()).toList(),
    };
