import 'package:json_annotation/json_annotation.dart';

part 'follow_bill_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class FollowBillEntity {
  final List<BillItem> fees;
  final String total;

  FollowBillEntity({
    required this.fees,
    required this.total,
  });

  factory FollowBillEntity.fromJson(Map<String, dynamic> json) {
    return _$FollowBillEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$FollowBillEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class BillItem {
  final String name;
  final String value;

  BillItem({
    required this.name,
    required this.value,
  });

  factory BillItem.fromJson(Map<String, dynamic> json) {
    return _$BillItemFromJson(json);
  }

  Map<String, dynamic> toJson() => _$BillItemToJson(this);
}
