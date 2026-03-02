// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crypto_amount_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CryptoAmountEntity _$CryptoAmountEntityFromJson(Map<String, dynamic> json) =>
    CryptoAmountEntity(
      image: json['image'] as String,
      amount: (json['amount'] as num).toDouble(),
      iso: json['iso'] as String,
    );

Map<String, dynamic> _$CryptoAmountEntityToJson(CryptoAmountEntity instance) =>
    <String, dynamic>{
      'image': instance.image,
      'amount': instance.amount,
      'iso': instance.iso,
    };
