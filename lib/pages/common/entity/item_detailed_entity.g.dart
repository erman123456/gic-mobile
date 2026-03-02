// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_detailed_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ItemDetailedEntity _$ItemDetailedEntityFromJson(Map<String, dynamic> json) =>
    ItemDetailedEntity(
      id: json['id'] as int,
      key: json['key'] as String,
      name: json['name'] as String,
      value: json['value'] as String,
      desc: json['desc'] as String,
    );

Map<String, dynamic> _$ItemDetailedEntityToJson(ItemDetailedEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'key': instance.key,
      'name': instance.name,
      'value': instance.value,
      'desc': instance.desc,
    };
