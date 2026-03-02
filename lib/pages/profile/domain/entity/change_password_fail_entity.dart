import 'package:json_annotation/json_annotation.dart';

part 'change_password_fail_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ChangePasswordFailEntity {
  List<String>? oldPassword;
  List<String>? newPassword;

  ChangePasswordFailEntity({
    this.oldPassword,
    this.newPassword,
  });

  factory ChangePasswordFailEntity.fromJson(Map<String, dynamic> json) {
    return _$ChangePasswordFailEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ChangePasswordFailEntityToJson(this);
}
