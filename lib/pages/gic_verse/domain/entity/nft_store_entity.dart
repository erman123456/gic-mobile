import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:json_annotation/json_annotation.dart';

import 'crypto_amount_entity.dart';

part 'nft_store_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class NftStoreEntity {
  final int mmId;
  final String image;
  final String name;
  final String status;
  final int max;
  final int minted;
  final int stock;
  final double interest;
  final CryptoAmountEntity equity;
  final CryptoAmountEntity price;
  final ItemEntity batch;
  final String benefitDescription;

  NftStoreEntity({
    required this.mmId,
    required this.image,
    required this.name,
    required this.status,
    required this.max,
    required this.minted,
    required this.stock,
    required this.interest,
    required this.equity,
    required this.price,
    required this.batch,
    required this.benefitDescription,
  });

  factory NftStoreEntity.fromJson(Map<String, dynamic> json) {
    return _$NftStoreEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$NftStoreEntityToJson(this);
}
