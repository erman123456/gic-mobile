import 'package:json_annotation/json_annotation.dart';

part 'withdraw_request_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class WithdrawRequestEntity {
  final String bankName;
  final String bankBranch;
  final String bankAccountName;
  final String bankAccountNumber;
  final num amount;
  final String? smsOtp;
  final String? emailOtp;

  WithdrawRequestEntity({
    required this.bankName,
    required this.bankBranch,
    required this.bankAccountName,
    required this.bankAccountNumber,
    required this.amount,
    this.smsOtp,
    this.emailOtp,
  });

  factory WithdrawRequestEntity.fromJson(Map<String, dynamic> json) {
    return _$WithdrawRequestEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$WithdrawRequestEntityToJson(this);
}
