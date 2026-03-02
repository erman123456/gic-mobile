import 'package:json_annotation/json_annotation.dart';

part 'get_level_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class GetLevelEntity {
  final String name;
  final num totalDownline;
  final String detail;

  GetLevelEntity({
    required this.name,
    required this.totalDownline,
    required this.detail,
  });

  factory GetLevelEntity.fromJson(Map<String, dynamic> json) {
    return _$GetLevelEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$GetLevelEntityToJson(this);
}
