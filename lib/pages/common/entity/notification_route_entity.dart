import 'package:json_annotation/json_annotation.dart';
import 'package:gic_mobile/shared/json_utils.dart';

part 'notification_route_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class NotificationRouteEntity {
  final String? route;
  final String? id;

  @JsonKey(toJson: JsonUtils.jsonToString, fromJson: JsonUtils.stringToJson)
  final Map<String, dynamic>? arg;

  NotificationRouteEntity({
    this.route,
    this.id,
    this.arg,
  });

  factory NotificationRouteEntity.fromJson(Map<String, dynamic> json) {
    return _$NotificationRouteEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$NotificationRouteEntityToJson(this);
}
