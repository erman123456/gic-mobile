// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sample_image_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SampleImageEntity _$SampleImageEntityFromJson(Map<String, dynamic> json) =>
    SampleImageEntity(
      identitySampleImage: json['identity_sample_image'] as String,
      selfieSampleImage: json['selfie_sample_image'] as String,
    );

Map<String, dynamic> _$SampleImageEntityToJson(SampleImageEntity instance) =>
    <String, dynamic>{
      'identity_sample_image': instance.identitySampleImage,
      'selfie_sample_image': instance.selfieSampleImage,
    };
