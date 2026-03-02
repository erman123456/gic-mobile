// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_support_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileSupportEntity _$ProfileSupportEntityFromJson(
        Map<String, dynamic> json) =>
    ProfileSupportEntity(
      faq: json['faq'] as String,
      whatsapp: json['whatsapp'] as String,
      privacyPolicy: json['privacy_policy'] as String,
      termsAndCondition: json['terms_and_condition'] as String,
    );

Map<String, dynamic> _$ProfileSupportEntityToJson(
        ProfileSupportEntity instance) =>
    <String, dynamic>{
      'faq': instance.faq,
      'whatsapp': instance.whatsapp,
      'privacy_policy': instance.privacyPolicy,
      'terms_and_condition': instance.termsAndCondition,
    };
