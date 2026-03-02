import 'package:json_annotation/json_annotation.dart';

part 'bank_data_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class BankDataEntity {
  final int id;
  final String accountNumber;
  final String accountName;

  @JsonKey(defaultValue: '')
  final String bankCity;

  final BankEntity bank;

  BankDataEntity({
    required this.id,
    required this.accountNumber,
    required this.accountName,
    required this.bankCity,
    required this.bank,
  });

  factory BankDataEntity.fromJson(Map<String, dynamic> json) {
    return _$BankDataEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$BankDataEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class BankEntity {
  final int id;
  final String bankName;

  BankEntity({
    required this.id,
    required this.bankName,
  });

  factory BankEntity.fromJson(Map<String, dynamic> json) {
    return _$BankEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$BankEntityToJson(this);
}
