import 'package:json_annotation/json_annotation.dart';

part 'notification_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class NotificationEntity {
  final int id;
  final String title;
  final String body;

  @JsonKey(defaultValue: '')
  final String htmlBody;
  
  final String image;
  final String? icon;
  final String? mobileAppRoute;
  final Map<String, dynamic>? mobileAppRouteData;
  final DateTime createdAt;
  final bool isRead;

  NotificationEntity({
    required this.id,
    required this.title,
    required this.body,
    required this.htmlBody,
    required this.image,
    required this.icon,
    this.mobileAppRoute,
    this.mobileAppRouteData,
    required this.createdAt,
    required this.isRead,
  });

  factory NotificationEntity.fromJson(Map<String, dynamic> json) {
    return _$NotificationEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$NotificationEntityToJson(this);
}
