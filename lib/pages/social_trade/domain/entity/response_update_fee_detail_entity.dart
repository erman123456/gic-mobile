import 'package:json_annotation/json_annotation.dart';

part 'response_update_fee_detail_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ResponseUpdateFeeDetailEntity {
  final String from;
  final String to;
  final String master;
  final String feeType;
  final String feeValue;
  final bool hasRespond;

  ResponseUpdateFeeDetailEntity({
    required this.from,
    required this.to,
    required this.master,
    required this.feeType,
    required this.feeValue,
    required this.hasRespond,
  });

  factory ResponseUpdateFeeDetailEntity.fromJson(Map<String, dynamic> json) {
    return _$ResponseUpdateFeeDetailEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ResponseUpdateFeeDetailEntityToJson(this);
}
