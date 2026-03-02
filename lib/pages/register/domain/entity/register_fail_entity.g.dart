// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_fail_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterFailEntity _$RegisterFailEntityFromJson(Map<String, dynamic> json) =>
    RegisterFailEntity(
      email:
          (json['email'] as List<dynamic>?)?.map((e) => e as String).toList(),
      phoneNumber: (json['phone_number'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      referralEmail: (json['referral_email'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$RegisterFailEntityToJson(RegisterFailEntity instance) =>
    <String, dynamic>{
      'email': instance.email,
      'phone_number': instance.phoneNumber,
      'referral_email': instance.referralEmail,
    };
