import 'package:json_annotation/json_annotation.dart';

part 'get_accounts_list_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class GetAccountsListEntity {
  final int accountNumber;
  final String accountType;
  final num balance;
  final num equity;
  final int typeId;
  final String image;

  GetAccountsListEntity({
    required this.accountNumber,
    required this.accountType,
    required this.balance,
    required this.equity,
    required this.typeId,
    required this.image,
  });

  factory GetAccountsListEntity.fromJson(Map<String, dynamic> json) {
    return _$GetAccountsListEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$GetAccountsListEntityToJson(this);
}
