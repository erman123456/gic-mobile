import 'package:json_annotation/json_annotation.dart';

part 'bridge_member_info_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class BridgeMemberInfoEntity {
  final int id;
  final String email;
  final num balance;

  BridgeMemberInfoEntity({
    required this.id,
    required this.email,
    required this.balance,
  });

  factory BridgeMemberInfoEntity.fromJson(Map<String, dynamic> json) {
    return _$BridgeMemberInfoEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$BridgeMemberInfoEntityToJson(this);
}
