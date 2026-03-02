// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_form_detail_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RequestFormDetailEntity _$RequestFormDetailEntityFromJson(
        Map<String, dynamic> json) =>
    RequestFormDetailEntity(
      description: json['description'] as String,
      tncDescription: json['tnc_description'] as String,
      tncLink: json['tnc_link'] as String,
      mt5VersionDescription: json['mt5_version_description'] as String,
      mt5AndroidLink: json['mt5_android_link'] as String,
      mt5IosLink: json['mt5_ios_link'] as String,
      currencyDescription: json['currency_description'] as String,
      leverageDescription: json['leverage_description'] as String,
      transactionApplicationAccountLink:
          json['transaction_application_account_link'] as String,
      mt5Option: (json['mt5_option'] as List<dynamic>)
          .map((e) => ItemEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      currencyOption: (json['currency_option'] as List<dynamic>)
          .map((e) => ItemEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      leverageOption: (json['leverage_option'] as List<dynamic>)
          .map((e) => ItemEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RequestFormDetailEntityToJson(
        RequestFormDetailEntity instance) =>
    <String, dynamic>{
      'description': instance.description,
      'tnc_description': instance.tncDescription,
      'tnc_link': instance.tncLink,
      'mt5_version_description': instance.mt5VersionDescription,
      'mt5_android_link': instance.mt5AndroidLink,
      'mt5_ios_link': instance.mt5IosLink,
      'currency_description': instance.currencyDescription,
      'leverage_description': instance.leverageDescription,
      'transaction_application_account_link':
          instance.transactionApplicationAccountLink,
      'mt5_option': instance.mt5Option.map((e) => e.toJson()).toList(),
      'currency_option':
          instance.currencyOption.map((e) => e.toJson()).toList(),
      'leverage_option':
          instance.leverageOption.map((e) => e.toJson()).toList(),
    };
