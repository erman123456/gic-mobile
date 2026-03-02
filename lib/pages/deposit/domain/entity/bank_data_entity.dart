import 'package:json_annotation/json_annotation.dart';

part 'bank_data_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class BankDataEntity {
  final int id;
  final String bankName;

  BankDataEntity({
    required this.id,
    required this.bankName,
  });

  factory BankDataEntity.fromJson(Map<String, dynamic> json) {
    return _$BankDataEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$BankDataEntityToJson(this);
}
