// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kyc_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

KycEntity _$KycEntityFromJson(Map<String, dynamic> json) => KycEntity(
      identityName: json['identity_name'] as String,
      identityNumber: json['identity_number'] as String,
      selfieImage: json['selfie_image'] as String,
      identityImage: json['identity_image'] as String,
      identityType:
          ItemEntity.fromJson(json['identity_type'] as Map<String, dynamic>),
      rejectMessage: json['reject_msg'] as String?,
    );

Map<String, dynamic> _$KycEntityToJson(KycEntity instance) => <String, dynamic>{
      'identity_name': instance.identityName,
      'identity_number': instance.identityNumber,
      'selfie_image': instance.selfieImage,
      'identity_image': instance.identityImage,
      'identity_type': instance.identityType.toJson(),
      'reject_msg': instance.rejectMessage,
    };
