import 'package:json_annotation/json_annotation.dart';

part 'list_options_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ListOptionsEntity {
  final List<BankListEntity> manual;
  final List<BankListEntity> auto;

  ListOptionsEntity({
    required this.manual,
    required this.auto,
  });

  factory ListOptionsEntity.fromJson(Map<String, dynamic> json) {
    return _$ListOptionsEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ListOptionsEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class BankListEntity {
  final int id;
  final String code;
  final String name;
  final int depositType;
  final String icon;
  final String info;
  final String description;
  final String subIcon;
  final BankInfoEntity? bankInfo;

  BankListEntity({
    required this.id,
    required this.code,
    required this.name,
    required this.depositType,
    required this.icon,
    required this.info,
    required this.description,
    required this.subIcon,
    required this.bankInfo,
  });

  factory BankListEntity.fromJson(Map<String, dynamic> json) {
    return _$BankListEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$BankListEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class BankInfoEntity {
  final String bankName;
  final String bankAccountNumber;
  final String bankAccountName;
  final String? depositId;

  BankInfoEntity({
    required this.bankName,
    required this.bankAccountNumber,
    required this.bankAccountName,
    required this.depositId,
  });

  factory BankInfoEntity.fromJson(Map<String, dynamic> json) {
    return _$BankInfoEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$BankInfoEntityToJson(this);
}
