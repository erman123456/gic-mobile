import 'package:json_annotation/json_annotation.dart';

part 'public_file_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class PublicFileEntity {
  final String promoCashbackDeposit;
  final String onlineMarketPlaceTnc;
  final String tncSocialTrade;
  final String tncSignal;
  final String tradingRules;
  final String mmRules;
  final String tncCompetition;
  final String tncIbRegistration;
  final String tncGicVerse;

  PublicFileEntity({
    required this.promoCashbackDeposit,
    required this.onlineMarketPlaceTnc,
    required this.tncSocialTrade,
    required this.tncSignal,
    required this.tradingRules,
    required this.mmRules,
    required this.tncCompetition,
    required this.tncIbRegistration,
    required this.tncGicVerse,
  });

  factory PublicFileEntity.fromJson(Map<String, dynamic> json) {
    return _$PublicFileEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$PublicFileEntityToJson(this);
}
