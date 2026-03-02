// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crypto_address_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CryptoAddressEntity _$CryptoAddressEntityFromJson(Map<String, dynamic> json) =>
    CryptoAddressEntity(
      info: json['info'] as String,
      isGenerated: json['is_generated'] as bool,
      address: json['address'] as String?,
    );

Map<String, dynamic> _$CryptoAddressEntityToJson(
        CryptoAddressEntity instance) =>
    <String, dynamic>{
      'info': instance.info,
      'is_generated': instance.isGenerated,
      'address': instance.address,
    };
