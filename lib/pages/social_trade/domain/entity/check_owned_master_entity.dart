import 'package:json_annotation/json_annotation.dart';

part 'check_owned_master_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class CheckOwnedMasterEntity {
  final bool isOwnedAccount;

  CheckOwnedMasterEntity({
    required this.isOwnedAccount,
  });

  factory CheckOwnedMasterEntity.fromJson(Map<String, dynamic> json) {
    return _$CheckOwnedMasterEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$CheckOwnedMasterEntityToJson(this);
}
