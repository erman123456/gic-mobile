import 'package:json_annotation/json_annotation.dart';

part 'fund_transfer_fail_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class FundTransferFailEntity {
  final List<String>? amount;

  FundTransferFailEntity({
    required this.amount,
  });

  factory FundTransferFailEntity.fromJson(Map<String, dynamic> json) {
    return _$FundTransferFailEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$FundTransferFailEntityToJson(this);
}
