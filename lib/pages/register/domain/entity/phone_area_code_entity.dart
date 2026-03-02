import 'package:json_annotation/json_annotation.dart';

part 'phone_area_code_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class PhoneAreaCodeEntity {
  final String name;
  final String flag;
  final String code;
  final String dialCode;

  PhoneAreaCodeEntity({
    required this.name,
    required this.flag,
    required this.code,
    required this.dialCode,
  });

  factory PhoneAreaCodeEntity.fromJson(Map<String, dynamic> json) {
    return _$PhoneAreaCodeEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$PhoneAreaCodeEntityToJson(this);
}
