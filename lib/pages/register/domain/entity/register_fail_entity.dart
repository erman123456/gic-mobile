import 'package:json_annotation/json_annotation.dart';

part 'register_fail_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class RegisterFailEntity {
  List<String>? email;
  List<String>? phoneNumber;
  List<String>? referralEmail;

  RegisterFailEntity({
    this.email,
    this.phoneNumber,
    this.referralEmail,
  });

  factory RegisterFailEntity.fromJson(Map<String, dynamic> json) {
    return _$RegisterFailEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$RegisterFailEntityToJson(this);
}
