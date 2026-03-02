import 'package:json_annotation/json_annotation.dart';

part 'history_following_list_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class HistoryFollowingListEntity {
  final int id;
  final int smFollowFeeTypeId;
  final DateTime lastFollowAt;
  final int smFollowMethodId;
  final String followType;
  final bool isPsOn;
  final int masterId;
  final int followerId;
  final String masterAccountName;
  final String masterAccountNumber;
  final String masterServer;
  final int followerServerId;
  final String followerAccountNumber;
  final int followerPlatformId;
  final String followerPlatformName;
  final String image;
  final bool isVerified;
  final num subscribeFee;
  final String profitTotal;
  final String smFollowMethodName;
  final int follower;
  final String gain;
  final String feeType;
  final String feeValue;

  HistoryFollowingListEntity({
    required this.id,
    required this.smFollowFeeTypeId,
    required this.lastFollowAt,
    required this.smFollowMethodId,
    required this.followType,
    required this.isPsOn,
    required this.masterId,
    required this.followerId,
    required this.masterAccountName,
    required this.masterAccountNumber,
    required this.masterServer,
    required this.followerServerId,
    required this.followerAccountNumber,
    required this.followerPlatformId,
    required this.followerPlatformName,
    required this.image,
    required this.isVerified,
    required this.subscribeFee,
    required this.profitTotal,
    required this.smFollowMethodName,
    required this.follower,
    required this.gain,
    required this.feeType,
    required this.feeValue,
  });

  factory HistoryFollowingListEntity.fromJson(Map<String, dynamic> json) {
    return _$HistoryFollowingListEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$HistoryFollowingListEntityToJson(this);
}
