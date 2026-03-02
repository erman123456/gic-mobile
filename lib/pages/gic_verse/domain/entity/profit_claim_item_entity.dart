import 'package:json_annotation/json_annotation.dart';

part 'profit_claim_item_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ProfitClaimItemEntity {
  final int month;
  final DateTime datetimeParsed;
  final double reward;
  final bool status;
  final String iso;

  ProfitClaimItemEntity({
    required this.month,
    required this.datetimeParsed,
    required this.reward,
    required this.status,
    required this.iso,
  });

  factory ProfitClaimItemEntity.fromJson(Map<String, dynamic> json) {
    return _$ProfitClaimItemEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ProfitClaimItemEntityToJson(this);
}
