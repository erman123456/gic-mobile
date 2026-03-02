import 'package:json_annotation/json_annotation.dart';

part 'following_list_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class FollowingListEntity {
  final num id;
  final String followType;
  final num masterId;
  final num followerId;
  final String masterAccountName;
  final String masterAccountNumber;
  final String masterServer;
  final String image;
  final bool isVerified;
  final String smFollowMethodName;
  final num follower;
  final num subscribeFee;
  final String profitTotal;
  final String gain;
  final String feeType;
  final String feeValue;
  final DateTime lastFollowAt;

  FollowingListEntity({
    required this.id,
    required this.followType,
    required this.masterId,
    required this.followerId,
    required this.masterAccountName,
    required this.masterAccountNumber,
    required this.masterServer,
    required this.image,
    required this.isVerified,
    required this.smFollowMethodName,
    required this.follower,
    required this.subscribeFee,
    required this.profitTotal,
    required this.gain,
    required this.feeType,
    required this.feeValue,
    required this.lastFollowAt,
  });

  factory FollowingListEntity.fromJson(Map<String, dynamic> json) {
    return _$FollowingListEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$FollowingListEntityToJson(this);
}
