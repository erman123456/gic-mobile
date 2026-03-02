import 'package:json_annotation/json_annotation.dart';

part 'status_follow_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class StatusFollowEntity {
  final FollowStatus statusId;
  final String status;
  final int? followerAccountId;
  final int? followerServerId;
  final String? masterAccountName;
  final int? masterServerId;
  final String? image;
  final bool? isVerified;
  final double? lotSize;
  final double? lotPrice;
  final double? followMultiplier;
  final String? followType;
  final int? followMethodId;

  StatusFollowEntity({
    required this.statusId,
    required this.status,
    required this.followerAccountId,
    required this.followerServerId,
    required this.masterAccountName,
    required this.masterServerId,
    required this.image,
    required this.isVerified,
    required this.lotSize,
    required this.lotPrice,
    required this.followMultiplier,
    required this.followType,
    required this.followMethodId,
  });

  factory StatusFollowEntity.fromJson(Map<String, dynamic> json) {
    return _$StatusFollowEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$StatusFollowEntityToJson(this);
}

enum FollowStatus {
  @JsonValue(0)
  notFollowing,
  @JsonValue(2)
  onProcess,
  @JsonValue(1)
  following,
}
