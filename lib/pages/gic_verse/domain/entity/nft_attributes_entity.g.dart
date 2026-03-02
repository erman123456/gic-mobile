// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nft_attributes_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NftAttributesEntity _$NftAttributesEntityFromJson(Map<String, dynamic> json) =>
    NftAttributesEntity(
      traitType: json['trait_type'] as String,
      value: json['value'] as String,
    );

Map<String, dynamic> _$NftAttributesEntityToJson(
        NftAttributesEntity instance) =>
    <String, dynamic>{
      'trait_type': instance.traitType,
      'value': instance.value,
    };
