import 'package:json_annotation/json_annotation.dart';

part 'voucher_history_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class VoucherHistoryEntity {
  List<HistoryItem> records;

  VoucherHistoryEntity({required this.records});

  factory VoucherHistoryEntity.fromJson(Map<String, dynamic> json) {
    return _$VoucherHistoryEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$VoucherHistoryEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class HistoryItem {
  final num amount;
  final String voucherCode;
  final DateTime redeemedAt;
  final String amountCurrency;
  final String status;

  HistoryItem({
    required this.amount,
    required this.voucherCode,
    required this.redeemedAt,
    required this.amountCurrency,
    required this.status,
  });

  factory HistoryItem.fromJson(Map<String, dynamic> json) {
    return _$HistoryItemFromJson(json);
  }

  Map<String, dynamic> toJson() => _$HistoryItemToJson(this);
}
