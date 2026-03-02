import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/crypto_transfer/domain/entity/crypto_iso_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'crypto_recipient_address_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class CryptoRecipientAddressEntity {
  final int id;
  final ItemEntity network;
  final CryptoIsoEntity currency;
  final String label;
  final String address;

  CryptoRecipientAddressEntity({
    required this.id,
    required this.network,
    required this.currency,
    required this.label,
    required this.address,
  });

  factory CryptoRecipientAddressEntity.fromJson(Map<String, dynamic> json) {
    return _$CryptoRecipientAddressEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$CryptoRecipientAddressEntityToJson(this);
}
