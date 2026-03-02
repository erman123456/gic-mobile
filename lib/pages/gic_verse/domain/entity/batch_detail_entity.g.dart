// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'batch_detail_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BatchDetailEntity _$BatchDetailEntityFromJson(Map<String, dynamic> json) =>
    BatchDetailEntity(
      id: json['id'] as int,
      name: json['name'] as String,
      philosophy: json['philosophy'] as String,
      batchDetailImages: (json['batch_detail_images'] as List<dynamic>)
          .map(
              (e) => BatchDetailImageEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BatchDetailEntityToJson(BatchDetailEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'philosophy': instance.philosophy,
      'batch_detail_images':
          instance.batchDetailImages.map((e) => e.toJson()).toList(),
    };
