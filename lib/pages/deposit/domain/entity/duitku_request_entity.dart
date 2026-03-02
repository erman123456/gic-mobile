import 'package:json_annotation/json_annotation.dart';

part 'duitku_request_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class DuitkuRequestEntity {
  final String? topUrl;
  final String? expiredPeriod;
  final int? transactionId;

  DuitkuRequestEntity({
    required this.topUrl,
    required this.expiredPeriod,
    required this.transactionId
  });

  factory DuitkuRequestEntity.fromJson(Map<String, dynamic> json) {
    return _$DuitkuRequestEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$DuitkuRequestEntityToJson(this);
}
