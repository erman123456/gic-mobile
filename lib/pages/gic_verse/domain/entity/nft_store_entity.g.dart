// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nft_store_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NftStoreEntity _$NftStoreEntityFromJson(Map<String, dynamic> json) =>
    NftStoreEntity(
      mmId: json['mm_id'] as int,
      image: json['image'] as String,
      name: json['name'] as String,
      status: json['status'] as String,
      max: json['max'] as int,
      minted: json['minted'] as int,
      stock: json['stock'] as int,
      interest: (json['interest'] as num).toDouble(),
      equity:
          CryptoAmountEntity.fromJson(json['equity'] as Map<String, dynamic>),
      price: CryptoAmountEntity.fromJson(json['price'] as Map<String, dynamic>),
      batch: ItemEntity.fromJson(json['batch'] as Map<String, dynamic>),
      benefitDescription: json['benefit_description'] as String,
    );

Map<String, dynamic> _$NftStoreEntityToJson(NftStoreEntity instance) =>
    <String, dynamic>{
      'mm_id': instance.mmId,
      'image': instance.image,
      'name': instance.name,
      'status': instance.status,
      'max': instance.max,
      'minted': instance.minted,
      'stock': instance.stock,
      'interest': instance.interest,
      'equity': instance.equity.toJson(),
      'price': instance.price.toJson(),
      'batch': instance.batch.toJson(),
      'benefit_description': instance.benefitDescription,
    };
