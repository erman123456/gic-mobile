import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'master_account_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class MasterAccountEntity {
  final int id;
  final String accountName;
  final String accountNumber;
  final int smServerId;
  final int smPlatformId;
  final int status;
  final int accountType;
  final String? photo;
  final String type;
  final String image;
  final int follower;
  final ItemEntity smServer;
  final ItemEntity smPlatform;
  @JsonKey(defaultValue: '')
  final String rejectMsg;

  MasterAccountEntity({
    required this.id,
    required this.accountName,
    required this.accountNumber,
    required this.smServerId,
    required this.smPlatformId,
    required this.status,
    required this.accountType,
    required this.photo,
    required this.type,
    required this.image,
    required this.follower,
    required this.smServer,
    required this.smPlatform,
    required this.rejectMsg,
  });

  factory MasterAccountEntity.fromJson(Map<String, dynamic> json) {
    return _$MasterAccountEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MasterAccountEntityToJson(this);
}
