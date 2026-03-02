// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kyc_fail_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

KycFailEntity _$KycFailEntityFromJson(Map<String, dynamic> json) =>
    KycFailEntity(
      idNumber: (json['id_number'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$KycFailEntityToJson(KycFailEntity instance) =>
    <String, dynamic>{
      'id_number': instance.idNumber,
    };
