import 'package:json_annotation/json_annotation.dart';

part 'follower_list_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class FollowerListEntity {
  final int id;
  final String followType;
  final int masterId;
  final int followerId;
  final String image;
  final String smFollowMethodName;
  final String masterAccountName;
  final num subscribeFee;
  final DateTime lastFollowDate;
  final String followerEmail;
  final String subscribeType;
  final String subscribeAmount;

  FollowerListEntity({
    required this.id,
    required this.followType,
    required this.masterId,
    required this.followerId,
    required this.image,
    required this.smFollowMethodName,
    required this.masterAccountName,
    required this.subscribeFee,
    required this.lastFollowDate,
    required this.followerEmail,
    required this.subscribeType,
    required this.subscribeAmount,
  });

  factory FollowerListEntity.fromJson(Map<String, dynamic> json) {
    return _$FollowerListEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$FollowerListEntityToJson(this);
}
