import 'package:json_annotation/json_annotation.dart';

part 'detail_filter_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class DetailFilterEntity {
  final int id;
  final String name;
  final String icon;

  DetailFilterEntity({
    required this.id,
    required this.name,
    required this.icon,
  });

  factory DetailFilterEntity.fromJson(Map<String, dynamic> json) {
    return _$DetailFilterEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$DetailFilterEntityToJson(this);
}
