import 'package:gic_mobile/pages/competition/domain/entity/competition_trade_account_entity.dart';
import 'package:json_annotation/json_annotation.dart';

import 'competition_category_entity.dart';

part 'competition_participant_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class CompetitionParticipantEntity {
  final String nickname;
  final String profileImage;
  final double joinEquity;
  final String finalJoinEquity;
  final int accountNumber;
  final CompetitionTradeAccountEntity competitionTradeAccount;
  final CompetitionCategoryEntity? competitionCategory;
  final double roi;
  final String finalRoi;
  final bool isCanReset;

  @JsonKey(defaultValue: -1)
  final int position;

  CompetitionParticipantEntity({
    required this.nickname,
    required this.profileImage,
    required this.joinEquity,
    required this.finalJoinEquity,
    required this.accountNumber,
    required this.competitionTradeAccount,
    required this.competitionCategory,
    required this.roi,
    required this.finalRoi,
    required this.position,
    required this.isCanReset,
  });

  factory CompetitionParticipantEntity.fromJson(Map<String, dynamic> json) {
    return _$CompetitionParticipantEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$CompetitionParticipantEntityToJson(this);
}
