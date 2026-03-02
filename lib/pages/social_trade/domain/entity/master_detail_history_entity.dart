import 'package:json_annotation/json_annotation.dart';

part 'master_detail_history_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class MasterActivityEntity {
  final List<MasterActivityItemEntity> records;

  MasterActivityEntity({required this.records});

  factory MasterActivityEntity.fromJson(Map<String, dynamic> json) {
    return _$MasterActivityEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MasterActivityEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class MasterActivityItemEntity {
  final DateTime openDate;
  final DateTime closeDate;
  final String symbol;
  final String action;
  final num lots;
  final num stopLoss;
  final num takeProfit;
  final num open;
  final num close;
  final num pips;
  final num profit;
  final num digits;

  MasterActivityItemEntity({
    required this.openDate,
    required this.closeDate,
    required this.symbol,
    required this.action,
    required this.lots,
    required this.stopLoss,
    required this.takeProfit,
    required this.open,
    required this.close,
    required this.pips,
    required this.profit,
    required this.digits,
  });

  factory MasterActivityItemEntity.fromJson(Map<String, dynamic> json) {
    return _$MasterActivityItemEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MasterActivityItemEntityToJson(this);
}
