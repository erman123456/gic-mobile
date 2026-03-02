import 'package:gic_mobile/shared/widget/trader_account_select.dart';
import 'package:json_annotation/json_annotation.dart';

part 'trade_account_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class TradeAccountEntity implements TraderAccountSelectAbstract {
  @override
  int accountNumber;

  @override
  String accountType;

  @override
  double? equity;

  @override
  double? balance;

  @override
  String image;

  TradeAccountEntity({
    required this.accountNumber,
    required this.accountType,
    required this.equity,
    required this.image,
    required this.balance,
  });

  factory TradeAccountEntity.fromJson(Map<String, dynamic> json) {
    return _$TradeAccountEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$TradeAccountEntityToJson(this);
}
