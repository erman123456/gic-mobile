import 'package:json_annotation/json_annotation.dart';

part 'create_master_trade_account_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class CreateMasterTradeAccountEntity {
  final int accountNumber;
  final String accountType;
  final String image;
  final double equity;
  final double balance;

  CreateMasterTradeAccountEntity({
    required this.accountNumber,
    required this.accountType,
    required this.image,
    required this.equity,
    required this.balance,
  });

  factory CreateMasterTradeAccountEntity.fromJson(Map<String, dynamic> json) {
    return _$CreateMasterTradeAccountEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$CreateMasterTradeAccountEntityToJson(this);
}
