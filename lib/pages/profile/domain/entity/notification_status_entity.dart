import 'package:json_annotation/json_annotation.dart';

part 'notification_status_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class NotificationStatusEntity {
  final bool isPushNotificationOn;

  NotificationStatusEntity({
    required this.isPushNotificationOn,
  });

  factory NotificationStatusEntity.fromJson(Map<String, dynamic> json) {
    return _$NotificationStatusEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$NotificationStatusEntityToJson(this);
}
