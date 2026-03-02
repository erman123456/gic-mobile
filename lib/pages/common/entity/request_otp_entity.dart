import 'package:json_annotation/json_annotation.dart';

part 'request_otp_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class RequestOtpEntity {
  final int expirationTime;
  final String unit;

  RequestOtpEntity({
    required this.expirationTime,
    required this.unit,
  });

  factory RequestOtpEntity.fromJson(Map<String, dynamic> json) {
    return _$RequestOtpEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$RequestOtpEntityToJson(this);
}
