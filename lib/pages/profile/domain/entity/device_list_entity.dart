import 'package:json_annotation/json_annotation.dart';

part 'device_list_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class DeviceListEntity {
  final List<DeviceListItemEntity> records;

  DeviceListEntity({required this.records});

  factory DeviceListEntity.fromJson(Map<String, dynamic> json) {
    return _$DeviceListEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$DeviceListEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class DeviceListItemEntity {
  final String device;
  final String ip;
  final String location;
  final DateTime loginAt;

  DeviceListItemEntity({
    required this.device,
    required this.ip,
    required this.location,
    required this.loginAt,
  });

  factory DeviceListItemEntity.fromJson(Map<String, dynamic> json) {
    return _$DeviceListItemEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$DeviceListItemEntityToJson(this);
}
