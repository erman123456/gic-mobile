// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crypto_recipient_address_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CryptoRecipientAddressEntity _$CryptoRecipientAddressEntityFromJson(
        Map<String, dynamic> json) =>
    CryptoRecipientAddressEntity(
      id: json['id'] as int,
      network: ItemEntity.fromJson(json['network'] as Map<String, dynamic>),
      currency:
          CryptoIsoEntity.fromJson(json['currency'] as Map<String, dynamic>),
      label: json['label'] as String,
      address: json['address'] as String,
    );

Map<String, dynamic> _$CryptoRecipientAddressEntityToJson(
        CryptoRecipientAddressEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'network': instance.network.toJson(),
      'currency': instance.currency.toJson(),
      'label': instance.label,
      'address': instance.address,
    };
