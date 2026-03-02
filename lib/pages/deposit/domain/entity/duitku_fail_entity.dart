import 'package:json_annotation/json_annotation.dart';

part 'duitku_fail_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class DuitkuFailEntity {
  final List<String>? amount;

  DuitkuFailEntity({
    required this.amount,
  });

  factory DuitkuFailEntity.fromJson(Map<String, dynamic> json) {
    return _$DuitkuFailEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$DuitkuFailEntityToJson(this);
}
