import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'option_data_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class OptionDataEntity {
  final List<MtServerEntity> servers;
  final List<ItemEntity> platforms;
  final List<ItemEntity> followMethods;

  OptionDataEntity({
    required this.servers,
    required this.platforms,
    required this.followMethods,
  });

  factory OptionDataEntity.fromJson(Map<String, dynamic> json) {
    return _$OptionDataEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$OptionDataEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class MtServerEntity {
  final int id;
  final String name;
  final bool isOnlyMt5;
  final bool isGicServer;

  MtServerEntity({
    required this.id,
    required this.name,
    required this.isOnlyMt5,
    required this.isGicServer,
  });

  factory MtServerEntity.fromJson(Map<String, dynamic> json) {
    return _$MtServerEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MtServerEntityToJson(this);
}
