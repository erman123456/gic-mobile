import 'package:json_annotation/json_annotation.dart';
part 'change_fee_provider_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ChangeFeeProviderEntity {
  final String startDate;
  final String endDate;
  final num subscriberCharge;
  final num adminFee;
  final num totalFee;
  final num balance;

  ChangeFeeProviderEntity({
    required this.startDate,
    required this.endDate,
    required this.subscriberCharge,
    required this.adminFee,
    required this.totalFee,
    required this.balance,
  });

  factory ChangeFeeProviderEntity.fromJson(Map<String, dynamic> json) {
    return _$ChangeFeeProviderEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ChangeFeeProviderEntityToJson(this);
}
