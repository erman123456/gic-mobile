// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'batch_detail_image_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BatchDetailImageEntity _$BatchDetailImageEntityFromJson(
        Map<String, dynamic> json) =>
    BatchDetailImageEntity(
      id: json['id'] as int,
      image: json['image'] as String,
      marketRarity: NftRarityEntity.fromJson(
          json['market_rarity'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BatchDetailImageEntityToJson(
        BatchDetailImageEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'image': instance.image,
      'market_rarity': instance.marketRarity.toJson(),
    };
