// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nft_rarity_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NftRarityEntity _$NftRarityEntityFromJson(Map<String, dynamic> json) =>
    NftRarityEntity(
      id: json['id'] as int,
      name: json['name'] as String,
      image: json['image'] as String,
      imageGacha: json['image_gacha'] as String,
    );

Map<String, dynamic> _$NftRarityEntityToJson(NftRarityEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'image': instance.image,
      'image_gacha': instance.imageGacha,
    };
