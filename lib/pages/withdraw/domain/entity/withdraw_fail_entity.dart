import 'package:json_annotation/json_annotation.dart';

part 'withdraw_fail_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class WithdrawFailEntity {
  final List<String>? amount;
  final List<String>? smsOtp;
  final List<String>? emailOtp;

  WithdrawFailEntity({
    required this.amount,
    required this.smsOtp,
    required this.emailOtp,
  });

  factory WithdrawFailEntity.fromJson(Map<String, dynamic> json) {
    return _$WithdrawFailEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$WithdrawFailEntityToJson(this);
}
