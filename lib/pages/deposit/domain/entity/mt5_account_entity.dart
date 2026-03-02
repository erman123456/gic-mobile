import 'package:json_annotation/json_annotation.dart';

part 'mt5_account_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class Mt5AccountEntity {
  final num balance;
  final String loginNumber;

  Mt5AccountEntity({
    required this.balance,
    required this.loginNumber,
  });

  factory Mt5AccountEntity.fromJson(Map<String, dynamic> json) {
    return _$Mt5AccountEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$Mt5AccountEntityToJson(this);
}
