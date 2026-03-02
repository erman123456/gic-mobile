import 'package:json_annotation/json_annotation.dart';

part 'activity_profile_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ActivityProfileEntity {
  final num profit;
  final num swap;
  final num deposit;
  final num commission;

  ActivityProfileEntity({
    required this.profit,
    required this.swap,
    required this.deposit,
    required this.commission,
  });

  factory ActivityProfileEntity.fromJson(Map<String, dynamic> json) {
    return _$ActivityProfileEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ActivityProfileEntityToJson(this);
}
