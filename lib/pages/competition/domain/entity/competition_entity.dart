import 'package:json_annotation/json_annotation.dart';

part 'competition_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class CompetitionEntity {
  final int id;
  final String image;
  final int wave;
  final DateTime startDate;
  final DateTime endDate;
  final DateTime registrationDeadlineAt;
  final int displayCurrentValue;
  final int displayMaxValue;
  final String displayDescription;
  final bool haveJoined;
  final bool hasStarted;
  final bool isCanJoin;
  final String title;
  final String sessionName;

  CompetitionEntity({
    required this.id,
    required this.image,
    required this.wave,
    required this.startDate,
    required this.endDate,
    required this.registrationDeadlineAt,
    required this.displayCurrentValue,
    required this.displayMaxValue,
    required this.displayDescription,
    required this.haveJoined,
    required this.hasStarted,
    required this.isCanJoin,
    required this.title,
    required this.sessionName,
  });

  factory CompetitionEntity.fromJson(Map<String, dynamic> json) {
    return _$CompetitionEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$CompetitionEntityToJson(this);
}
