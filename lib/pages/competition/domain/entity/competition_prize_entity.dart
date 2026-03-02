import 'package:json_annotation/json_annotation.dart';

part 'competition_prize_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class CompetitionPrizeEntity {
  final int id;
  final String name;
  final double value;
  final String description;
  final String image;

  CompetitionPrizeEntity({
    required this.id,
    required this.name,
    required this.value,
    required this.description,
    required this.image,
  });

  factory CompetitionPrizeEntity.fromJson(Map<String, dynamic> json) {
    return _$CompetitionPrizeEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$CompetitionPrizeEntityToJson(this);
}
