import 'package:json_annotation/json_annotation.dart';

part 'subscribe_fee_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class SubscribeFeeEntity {
  final num signalSubscribeFee;
  final String period;
  final num total;

  SubscribeFeeEntity({
    required this.signalSubscribeFee,
    required this.period,
    required this.total,
  });

  factory SubscribeFeeEntity.fromJson(Map<String, dynamic> json) {
    return _$SubscribeFeeEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$SubscribeFeeEntityToJson(this);
}
