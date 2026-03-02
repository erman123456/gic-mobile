import 'package:json_annotation/json_annotation.dart';

part 'module_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ModuleEntity {
  final int moduleNumber;
  final String title;
  final String image;
  final String link;
  final String author;
  final String publishedAt;
  final String moduleName;

  ModuleEntity({
    required this.moduleNumber,
    required this.title,
    required this.image,
    required this.link,
    required this.author,
    required this.publishedAt,
    required this.moduleName,
  });

  factory ModuleEntity.fromJson(Map<String, dynamic> json) {
    return _$ModuleEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ModuleEntityToJson(this);
}
