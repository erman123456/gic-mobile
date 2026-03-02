import 'package:json_annotation/json_annotation.dart';

part 'class_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ClassEntity {
  final int id;
  final String name;
  final String slugName;
  final String image;

  ClassEntity({
    required this.id,
    required this.name,
    required this.slugName,
    required this.image,
  });

  factory ClassEntity.fromJson(Map<String, dynamic> json) {
    return _$ClassEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ClassEntityToJson(this);
}
