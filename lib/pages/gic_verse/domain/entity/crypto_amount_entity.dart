import 'package:gic_mobile/shared/extension_function.dart';
import 'package:json_annotation/json_annotation.dart';

part 'crypto_amount_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class CryptoAmountEntity {
  final String image;
  final double amount;
  final String iso;

  CryptoAmountEntity({
    required this.image,
    required this.amount,
    required this.iso,
  });

  factory CryptoAmountEntity.fromJson(Map<String, dynamic> json) {
    return _$CryptoAmountEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$CryptoAmountEntityToJson(this);

  String toPriceWithIso() => '${amount.toPriceFormat()} $iso';
}
