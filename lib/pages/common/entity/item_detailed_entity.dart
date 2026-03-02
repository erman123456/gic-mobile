import 'package:json_annotation/json_annotation.dart';

part 'item_detailed_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ItemDetailedEntity {
  final int id;
  final String key;
  final String name;
  final String value;
  final String desc;

  ItemDetailedEntity({
    required this.id,
    required this.key,
    required this.name,
    required this.value,
    required this.desc,
  });

  factory ItemDetailedEntity.fromJson(Map<String, dynamic> json) {
    return _$ItemDetailedEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ItemDetailedEntityToJson(this);
}
