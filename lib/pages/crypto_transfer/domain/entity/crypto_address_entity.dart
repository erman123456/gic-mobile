import 'package:json_annotation/json_annotation.dart';

part 'crypto_address_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class CryptoAddressEntity {
  final String info;
  final bool isGenerated;
  final String? address;

  CryptoAddressEntity({
    required this.info,
    required this.isGenerated,
    required this.address,
  });

  factory CryptoAddressEntity.fromJson(Map<String, dynamic> json) {
    return _$CryptoAddressEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$CryptoAddressEntityToJson(this);
}
