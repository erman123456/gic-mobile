import 'package:json_annotation/json_annotation.dart';

part 'activity_item_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ActivityItemEntity {
  final num profit;
  final num deposit;
  final num commission;

  ActivityItemEntity({
    required this.profit,
    required this.deposit,
    required this.commission,
  });

  factory ActivityItemEntity.fromJson(Map<String, dynamic> json) {
    return _$ActivityItemEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ActivityItemEntityToJson(this);
}
