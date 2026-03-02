// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_free_nft_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MyFreeNftEntity _$MyFreeNftEntityFromJson(Map<String, dynamic> json) =>
    MyFreeNftEntity(
      id: json['id'] as int? ?? -1,
      name: json['name'] as String,
      image: json['image'] as String,
      philosophy: json['philosophy'] as String,
      attributes: (json['attributes'] as List<dynamic>)
          .map((e) => TraitEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MyFreeNftEntityToJson(MyFreeNftEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'image': instance.image,
      'philosophy': instance.philosophy,
      'attributes': instance.attributes.map((e) => e.toJson()).toList(),
    };
