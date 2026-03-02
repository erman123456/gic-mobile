// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'price_ticker_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PriceTickerEntity _$PriceTickerEntityFromJson(Map<String, dynamic> json) =>
    PriceTickerEntity(
      fromAmount: (json['from_amount'] as num).toDouble(),
      fromIso: json['from_iso'] as String,
      toAmount: (json['to_amount'] as num).toDouble(),
      toIso: json['to_iso'] as String,
      price: (json['price'] as num).toDouble(),
    );

Map<String, dynamic> _$PriceTickerEntityToJson(PriceTickerEntity instance) =>
    <String, dynamic>{
      'from_amount': instance.fromAmount,
      'from_iso': instance.fromIso,
      'to_amount': instance.toAmount,
      'to_iso': instance.toIso,
      'price': instance.price,
    };
