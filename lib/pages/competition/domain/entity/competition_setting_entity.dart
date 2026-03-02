import 'package:json_annotation/json_annotation.dart';

part 'competition_setting_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class CompetitionSettingEntity {
  final int id;
  final String title;
  final String image;
  final int wave;
  final DateTime startDate;
  final DateTime endDate;
  final bool isCanJoin;
  final bool haveJoined;
  final bool hasStarted;

  CompetitionSettingEntity({
    required this.id,
    required this.title,
    required this.image,
    required this.wave,
    required this.startDate,
    required this.endDate,
    required this.isCanJoin,
    required this.haveJoined,
    required this.hasStarted,
  });

  factory CompetitionSettingEntity.fromJson(Map<String, dynamic> json) {
    return _$CompetitionSettingEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$CompetitionSettingEntityToJson(this);
}
