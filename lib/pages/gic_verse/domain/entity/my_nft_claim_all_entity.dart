import 'package:json_annotation/json_annotation.dart';

import 'my_nft_entity.dart';

part 'my_nft_claim_all_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class MyNftClaimAllEntity {
  final num totalRewards;
  final num totalGasFee;
  final List<ClaimRewardEntity> records;

  MyNftClaimAllEntity({
    required this.totalRewards,
    required this.totalGasFee,
    required this.records,
  });

  factory MyNftClaimAllEntity.fromJson(Map<String, dynamic> json) {
    return _$MyNftClaimAllEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MyNftClaimAllEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ClaimRewardEntity {
  final MyNftEntity myNft;
  final num reward;
  final bool status;

  ClaimRewardEntity({
  required this.myNft,
  required this.reward,
  required this.status,
  });

  factory ClaimRewardEntity.fromJson(Map<String, dynamic> json) {
    return _$ClaimRewardEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ClaimRewardEntityToJson(this);
}
