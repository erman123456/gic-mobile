import 'package:json_annotation/json_annotation.dart';

part 'follow_fee_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class FollowFeeEntity {
  final num followFee;
  final num vpsFee;
  final num total;

  FollowFeeEntity({
    required this.followFee,
    required this.vpsFee,
    required this.total,
  });

  factory FollowFeeEntity.fromJson(Map<String, dynamic> json) {
    return _$FollowFeeEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$FollowFeeEntityToJson(this);
}
