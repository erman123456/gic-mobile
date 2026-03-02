import 'package:json_annotation/json_annotation.dart';

part 'item_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ItemEntity {
  final int id;
  final String name;

  ItemEntity({
    required this.id,
    required this.name,
  });

  factory ItemEntity.fromJson(Map<String, dynamic> json) {
    return _$ItemEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ItemEntityToJson(this);
}
