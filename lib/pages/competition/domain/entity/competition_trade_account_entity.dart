import 'package:json_annotation/json_annotation.dart';

part 'competition_trade_account_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class CompetitionTradeAccountEntity {
  final String image;
  final String accountType;
  final int accountNumber;
  final double? equity;

  CompetitionTradeAccountEntity({
    required this.image,
    required this.accountType,
    required this.accountNumber,
    required this.equity,
  });

  factory CompetitionTradeAccountEntity.fromJson(Map<String, dynamic> json) {
    return _$CompetitionTradeAccountEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$CompetitionTradeAccountEntityToJson(this);
}
