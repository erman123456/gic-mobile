import 'package:json_annotation/json_annotation.dart';

part 'account_detail_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class AccountDetailEntity {
  final String loginNumber;
  final num balance;
  final num margin;
  final num equity;

  @JsonKey(name: 'marginfree')
  final num marginFree;

  @JsonKey(name: 'marginlevel')
  final num marginLevel;

  final String type;
  final String leverage;
  final String comment;
  final int typeId;
  final int serverId;
  final String server;
  final String description;
  final bool isPlDisable;
  final bool isMmConnectDisable;
  final String mmConnectStatus;
  final String mmConnectDescription;
  final num totalProfit;
  final num profit;

  @JsonKey(defaultValue: false)
  final bool isMmConnect;

  AccountDetailEntity({
    required this.loginNumber,
    required this.balance,
    required this.margin,
    required this.equity,
    required this.marginFree,
    required this.marginLevel,
    required this.type,
    required this.typeId,
    required this.comment,
    required this.serverId,
    required this.server,
    required this.description,
    required this.leverage,
    required this.profit,
    required this.totalProfit,
    required this.isPlDisable,
    required this.isMmConnect,
    required this.isMmConnectDisable,
    required this.mmConnectStatus,
    required this.mmConnectDescription,
  });

  factory AccountDetailEntity.fromJson(Map<String, dynamic> json) {
    return _$AccountDetailEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AccountDetailEntityToJson(this);
}
