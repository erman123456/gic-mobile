import 'package:json_annotation/json_annotation.dart';

part 'trader_affiliate_percentage_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class TraderAffiliatePercentageEntity {
  final num lastWeek;

  TraderAffiliatePercentageEntity({
    required this.lastWeek,
  });

  factory TraderAffiliatePercentageEntity.fromJson(Map<String, dynamic> json) {
    return _$TraderAffiliatePercentageEntityFromJson(json);
  }

  Map<String, dynamic> toJson() =>
      _$TraderAffiliatePercentageEntityToJson(this);
}
