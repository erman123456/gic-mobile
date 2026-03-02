import 'package:json_annotation/json_annotation.dart';

part 'auto_bca_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class AutoBcaEntity {
  final String bankName;
  final String accountNumber;
  final String accountName;
  final String depositId;

  AutoBcaEntity({
    required this.bankName,
    required this.accountNumber,
    required this.accountName,
    required this.depositId,
  });

  factory AutoBcaEntity.fromJson(Map<String, dynamic> json) {
    return _$AutoBcaEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AutoBcaEntityToJson(this);
}
