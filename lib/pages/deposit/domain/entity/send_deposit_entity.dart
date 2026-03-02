import 'package:json_annotation/json_annotation.dart';

part 'send_deposit_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class SendDepositEntity {
  final dynamic transferPhoto;
  final int? bankId;
  final String? accountName;
  final String? accountNumber;
  final num amount;
  final String? paymentMethod;
  final String? phoneNumber;
  final String toType;
  final String toValue;
  final int depositType;
  final String? depositId;

  SendDepositEntity({
    required this.transferPhoto,
    this.bankId,
    this.accountName,
    this.accountNumber,
    required this.amount,
    this.paymentMethod,
    this.phoneNumber,
    required this.toType,
    required this.toValue,
    required this.depositType,
    this.depositId,
  });

  factory SendDepositEntity.fromJson(Map<String, dynamic> json) {
    return _$SendDepositEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$SendDepositEntityToJson(this);
}
