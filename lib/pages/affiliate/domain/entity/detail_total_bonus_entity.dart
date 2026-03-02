import 'package:json_annotation/json_annotation.dart';

part 'detail_total_bonus_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class DetailTotalBonusEntity {
  final num totalBonusLevel;

  DetailTotalBonusEntity({
    required this.totalBonusLevel,
  });

  factory DetailTotalBonusEntity.fromJson(Map<String, dynamic> json) {
    return _$DetailTotalBonusEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$DetailTotalBonusEntityToJson(this);
}
