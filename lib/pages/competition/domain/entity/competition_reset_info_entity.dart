import 'package:json_annotation/json_annotation.dart';

part 'competition_reset_info_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class CompetitionResetInfoEntity {
  final double joinEquity;
  final double currentEquity;
  final double minimumEquity;

  CompetitionResetInfoEntity({
    required this.joinEquity,
    required this.currentEquity,
    required this.minimumEquity,
  });

  factory CompetitionResetInfoEntity.fromJson(Map<String, dynamic> json) {
    return _$CompetitionResetInfoEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$CompetitionResetInfoEntityToJson(this);
}
