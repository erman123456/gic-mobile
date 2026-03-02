import 'package:json_annotation/json_annotation.dart';

part 'withdraw_crypto_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class WithdrawCryptoEntity {
  final String? iso;
  final String address;
  final num amount;
  final String? smsOtp;
  final String? emailOtp;

  WithdrawCryptoEntity({
    required this.iso,
    required this.address,
    required this.amount,
    this.smsOtp,
    this.emailOtp,
  });
  factory WithdrawCryptoEntity.fromJson(Map<String, dynamic> json) {
    return _$WithdrawCryptoEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$WithdrawCryptoEntityToJson(this);
}
