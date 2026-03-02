import 'package:json_annotation/json_annotation.dart';

part 'follow_master_data_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class FollowMasterDataEntity {
  final num platformId;
  final num serverId;
  final num accountNumber;
  final String accountPassword;
  final num followMethodId;
  final String followType;
  final num masterId;
  final num? lotPrice;
  final num? lotSize;
  final num? followMultiplier;

  FollowMasterDataEntity({
    required this.platformId,
    required this.serverId,
    required this.accountNumber,
    required this.accountPassword,
    required this.followMethodId,
    required this.followType,
    required this.masterId,
    required this.lotPrice,
    required this.lotSize,
    required this.followMultiplier,
  });

  factory FollowMasterDataEntity.fromJson(Map<String, dynamic> json) {
    return _$FollowMasterDataEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$FollowMasterDataEntityToJson(this);
}
