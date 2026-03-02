import 'package:json_annotation/json_annotation.dart';

part 'competition_category_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class CompetitionCategoryEntity {
  final int id;
  final String name;
  final double minimumEquity;
  final String finalMinimumEquity;
  final String description;

  CompetitionCategoryEntity({
    required this.id,
    required this.name,
    required this.minimumEquity,
    required this.finalMinimumEquity,
    required this.description,
  });

  factory CompetitionCategoryEntity.fromJson(Map<String, dynamic> json) {
    return _$CompetitionCategoryEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$CompetitionCategoryEntityToJson(this);
}
