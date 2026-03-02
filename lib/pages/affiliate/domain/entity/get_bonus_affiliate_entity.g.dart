// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_bonus_affiliate_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetBonusAffiliateEntity _$GetBonusAffiliateEntityFromJson(
        Map<String, dynamic> json) =>
    GetBonusAffiliateEntity(
      loginNumber: json['login_number'] as String,
      balance: json['balance'] as int,
      marginFree: json['margin_free'] as int,
      marginLevel: json['margin_level'] as int,
      type: json['type'] as String,
      comment: json['comment'] as String,
    );

Map<String, dynamic> _$GetBonusAffiliateEntityToJson(
        GetBonusAffiliateEntity instance) =>
    <String, dynamic>{
      'login_number': instance.loginNumber,
      'balance': instance.balance,
      'margin_free': instance.marginFree,
      'margin_level': instance.marginLevel,
      'type': instance.type,
      'comment': instance.comment,
    };
