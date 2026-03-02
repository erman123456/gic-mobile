import 'package:json_annotation/json_annotation.dart';

part 'get_bonus_affiliate_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class GetBonusAffiliateEntity   {

  final String loginNumber;
  final int balance;
  final int marginFree;
  final int marginLevel;
  final String type;
  final String comment;
  GetBonusAffiliateEntity({
    required this.loginNumber,
    required this.balance,
    required this.marginFree,
    required this.marginLevel,
    required this.type,
    required this.comment
});

  factory GetBonusAffiliateEntity.fromJson(Map<String, dynamic> json) {
    return _$GetBonusAffiliateEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$GetBonusAffiliateEntityToJson(this);
}
