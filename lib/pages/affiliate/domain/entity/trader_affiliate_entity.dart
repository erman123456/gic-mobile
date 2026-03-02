import 'package:json_annotation/json_annotation.dart';

part 'trader_affiliate_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class TraderAffiliateEntity {
  final num allTime;
  final num lastWeek;
  final num lastMonth;

  TraderAffiliateEntity({
    required this.allTime,
    required this.lastWeek,
    required this.lastMonth,
  });

  factory TraderAffiliateEntity.fromJson(Map<String, dynamic> json) {
    return _$TraderAffiliateEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$TraderAffiliateEntityToJson(this);
}
