import 'package:json_annotation/json_annotation.dart';

part 'fund_transfer_account_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class FundTransferAccountEntity {
  final String type;
  final String value;
  final String name;
  final num? credit;
  final num balance;
  final bool isUsedPromoCode;

  FundTransferAccountEntity({
    required this.type,
    required this.value,
    required this.name,
    required this.credit,
    required this.balance,
    required this.isUsedPromoCode,
  });

  factory FundTransferAccountEntity.fromJson(Map<String, dynamic> json) {
    return _$FundTransferAccountEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$FundTransferAccountEntityToJson(this);
}
