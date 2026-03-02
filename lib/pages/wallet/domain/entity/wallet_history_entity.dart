import 'package:json_annotation/json_annotation.dart';

part 'wallet_history_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class WalletHistoryEntity {
  final int id;
  final String amount;
  final String amountType;
  final int status;
  @JsonKey(name: 'date')
  final DateTime dateTime;
  final String statusValue;
  final String action;
  final String description;

  WalletHistoryEntity({
    required this.id,
    required this.amount,
    required this.amountType,
    required this.status,
    required this.dateTime,
    required this.statusValue,
    required this.action,
    required this.description,
  });

  factory WalletHistoryEntity.fromJson(Map<String, dynamic> json) {
    return _$WalletHistoryEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$WalletHistoryEntityToJson(this);
}
