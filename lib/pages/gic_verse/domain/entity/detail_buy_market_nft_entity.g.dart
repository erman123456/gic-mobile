// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'detail_buy_market_nft_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DetailBuyMarketNftEntity _$DetailBuyMarketNftEntityFromJson(
        Map<String, dynamic> json) =>
    DetailBuyMarketNftEntity(
      price: json['price'] as num,
      balance: json['balance'] as num,
      total: json['total'] as num,
      name: json['name'] as String,
      iso: json['iso'] as String,
    );

Map<String, dynamic> _$DetailBuyMarketNftEntityToJson(
        DetailBuyMarketNftEntity instance) =>
    <String, dynamic>{
      'price': instance.price,
      'balance': instance.balance,
      'total': instance.total,
      'name': instance.name,
      'iso': instance.iso,
    };
