import 'package:json_annotation/json_annotation.dart';

part 'user_balance_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class UserBalanceEntity {
  final num gicGict;
  final num gicGictToIdr;
  final num gicGictRate;
  final String gicGictChange;
  final num primadaxGict;
  final num primadaxGictToIdr;
  final num primadaxIdr;
  final num primadaxIdrToGict;
  final num wgicGict;
  final num wgicGictToIdr;
  final num wgicGictRate;
  final String wgicGictChange;
  final num totalIdrEstimation;
  final num totalGictEstimation;

  @JsonKey(defaultValue: false)
  final bool hasUnclaimedFreeNft;

  @JsonKey(name: 'mt5_gict')
  final List<Mt5AccountEntity> listMt5Account;

  UserBalanceEntity({
    required this.gicGict,
    required this.gicGictToIdr,
    required this.gicGictRate,
    required this.gicGictChange,
    required this.primadaxGict,
    required this.primadaxGictToIdr,
    required this.primadaxIdr,
    required this.primadaxIdrToGict,
    required this.wgicGict,
    required this.wgicGictToIdr,
    required this.wgicGictRate,
    required this.wgicGictChange,
    required this.totalIdrEstimation,
    required this.totalGictEstimation,
    required this.hasUnclaimedFreeNft,
    required this.listMt5Account,
  });

  factory UserBalanceEntity.fromJson(Map<String, dynamic> json) {
    return _$UserBalanceEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$UserBalanceEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class Mt5AccountEntity {
  num balance;
  String loginNumber;

  Mt5AccountEntity({
    required this.balance,
    required this.loginNumber,
  });

  factory Mt5AccountEntity.fromJson(Map<String, dynamic> json) {
    return _$Mt5AccountEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$Mt5AccountEntityToJson(this);
}
