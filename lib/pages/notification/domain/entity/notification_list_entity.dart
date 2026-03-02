import 'package:gic_mobile/pages/notification/domain/entity/notification_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'notification_list_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class NotificationListEntity {
  final List<NotificationEntity> records;

  NotificationListEntity({required this.records});

  factory NotificationListEntity.fromJson(Map<String, dynamic> json) {
    return _$NotificationListEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$NotificationListEntityToJson(this);
}
