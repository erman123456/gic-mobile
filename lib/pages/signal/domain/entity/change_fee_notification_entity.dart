import 'package:json_annotation/json_annotation.dart';
part 'change_fee_notification_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ChangeFeeNotificationEntity {
  final String providerName;
  final num subscribeFee;
  final bool hasRespond;

  ChangeFeeNotificationEntity({
    required this.providerName,
    required this.subscribeFee,
    required this.hasRespond,
  });

  factory ChangeFeeNotificationEntity.fromJson(Map<String, dynamic> json) {
    return _$ChangeFeeNotificationEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ChangeFeeNotificationEntityToJson(this);
}
