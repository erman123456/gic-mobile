// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exchange_link_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExchangeLinkEntity _$ExchangeLinkEntityFromJson(Map<String, dynamic> json) =>
    ExchangeLinkEntity(
      primadaxHomepageUrl: json['primadax_homepage_url'] as String,
      primadaxTradingUrl: json['primadax_trading_url'] as String,
    );

Map<String, dynamic> _$ExchangeLinkEntityToJson(ExchangeLinkEntity instance) =>
    <String, dynamic>{
      'primadax_homepage_url': instance.primadaxHomepageUrl,
      'primadax_trading_url': instance.primadaxTradingUrl,
    };
