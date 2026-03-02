import 'package:json_annotation/json_annotation.dart';

part 'verify_otp_data_fail_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class VerifyOtpDataFailEntity {
  final List<String>? smsOtpCode;
  final List<String>? emailOtpCode;
  final List<String>? reason;

  VerifyOtpDataFailEntity({
    required this.smsOtpCode,
    required this.emailOtpCode,
    required this.reason,
  });

  factory VerifyOtpDataFailEntity.fromJson(Map<String, dynamic> json) {
    return _$VerifyOtpDataFailEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$VerifyOtpDataFailEntityToJson(this);
}
