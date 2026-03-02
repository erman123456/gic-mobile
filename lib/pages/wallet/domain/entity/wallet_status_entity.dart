import 'package:json_annotation/json_annotation.dart';

part 'wallet_status_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class WalletStatusEntity {
  final WalletStatus deposit;
  final WalletStatus transfer;
  final WalletStatus idrWithdraw;
  final WalletStatus gictWithdraw;
  final WalletStatus voucher;
  final WalletStatus exchange;

  WalletStatusEntity({
    required this.deposit,
    required this.transfer,
    required this.idrWithdraw,
    required this.gictWithdraw,
    required this.voucher,
    required this.exchange,
  });

  factory WalletStatusEntity.fromJson(Map<String, dynamic> json) {
    return _$WalletStatusEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$WalletStatusEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class WalletStatus {
  final bool isDisabled;
  final String message;

  WalletStatus({
    required this.isDisabled,
    required this.message,
  });

  factory WalletStatus.fromJson(Map<String, dynamic> json) {
    return _$WalletStatusFromJson(json);
  }

  Map<String, dynamic> toJson() => _$WalletStatusToJson(this);
}
