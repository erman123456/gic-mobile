// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'option_data_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OptionDataEntity _$OptionDataEntityFromJson(Map<String, dynamic> json) =>
    OptionDataEntity(
      servers: (json['servers'] as List<dynamic>)
          .map((e) => MtServerEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      platforms: (json['platforms'] as List<dynamic>)
          .map((e) => ItemEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      followMethods: (json['follow_methods'] as List<dynamic>)
          .map((e) => ItemEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OptionDataEntityToJson(OptionDataEntity instance) =>
    <String, dynamic>{
      'servers': instance.servers.map((e) => e.toJson()).toList(),
      'platforms': instance.platforms.map((e) => e.toJson()).toList(),
      'follow_methods': instance.followMethods.map((e) => e.toJson()).toList(),
    };

MtServerEntity _$MtServerEntityFromJson(Map<String, dynamic> json) =>
    MtServerEntity(
      id: json['id'] as int,
      name: json['name'] as String,
      isOnlyMt5: json['is_only_mt5'] as bool,
      isGicServer: json['is_gic_server'] as bool,
    );

Map<String, dynamic> _$MtServerEntityToJson(MtServerEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'is_only_mt5': instance.isOnlyMt5,
      'is_gic_server': instance.isGicServer,
    };
