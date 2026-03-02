// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'market_status_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MarketStatusEntity _$MarketStatusEntityFromJson(Map<String, dynamic> json) =>
    MarketStatusEntity(
      isShowExchange: json['is_show_exchange'] as bool,
      isShowTransfer: json['is_show_transfer'] as bool,
    );

Map<String, dynamic> _$MarketStatusEntityToJson(MarketStatusEntity instance) =>
    <String, dynamic>{
      'is_show_exchange': instance.isShowExchange,
      'is_show_transfer': instance.isShowTransfer,
    };
