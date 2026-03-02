// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'provider_signal_filter_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProviderSignalFilterEntity _$ProviderSignalFilterEntityFromJson(
        Map<String, dynamic> json) =>
    ProviderSignalFilterEntity(
      price: (json['price'] as List<dynamic>)
          .map((e) => ItemEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      order: (json['order'] as List<dynamic>)
          .map((e) => ItemEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ProviderSignalFilterEntityToJson(
        ProviderSignalFilterEntity instance) =>
    <String, dynamic>{
      'price': instance.price.map((e) => e.toJson()).toList(),
      'order': instance.order.map((e) => e.toJson()).toList(),
    };
