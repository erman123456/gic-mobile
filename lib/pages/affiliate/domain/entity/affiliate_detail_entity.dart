import 'package:json_annotation/json_annotation.dart';

part 'affiliate_detail_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class AffiliateDetailEntity {
  final List<DetailItemEntity> records;

  AffiliateDetailEntity({
    required this.records,
  });

  factory AffiliateDetailEntity.fromJson(Map<String, dynamic> json) {
    return _$AffiliateDetailEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AffiliateDetailEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class DetailItemEntity {
  final String email;
  final num traderAffiliate;
  final num marketMakerAffiliate;
  final num marketMakerFee;
  final num total;

  DetailItemEntity({
    required this.email,
    required this.traderAffiliate,
    required this.marketMakerAffiliate,
    required this.marketMakerFee,
    required this.total,
  });

  factory DetailItemEntity.fromJson(Map<String, dynamic> json) {
    return _$DetailItemEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$DetailItemEntityToJson(this);
}
