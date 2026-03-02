import 'package:json_annotation/json_annotation.dart';

part 'manual_deposit_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ManualDepositEntity {
  final String transferPhotoUri;
  final int bankId;
  final String accountName;
  final String accountNumber;
  final num amount;

  ManualDepositEntity({
    required this.transferPhotoUri,
    required this.bankId,
    required this.accountName,
    required this.accountNumber,
    required this.amount,
  });

  factory ManualDepositEntity.fromJson(Map<String, dynamic> json) {
    return _$ManualDepositEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ManualDepositEntityToJson(this);
}
