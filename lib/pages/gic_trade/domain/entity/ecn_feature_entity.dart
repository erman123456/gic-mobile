import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'ecn_feature_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class EcnFeatureEntity {
  final List<ItemEntity> leverage;
  final String feeAndCommission;
  final String swap;
  final String minimumLotSize;
  final String maximumLotSize;
  final String orderExecution;
  final String minimumDeposit;
  final String hedgedMarginPercentage;
  final String marginCallPercentage;
  final String stopOutPercentage;
  final String negativeBalanceProtection;
  final bool isCanCreate;

  EcnFeatureEntity({
    required this.leverage,
    required this.feeAndCommission,
    required this.swap,
    required this.minimumLotSize,
    required this.maximumLotSize,
    required this.orderExecution,
    required this.minimumDeposit,
    required this.hedgedMarginPercentage,
    required this.marginCallPercentage,
    required this.stopOutPercentage,
    required this.negativeBalanceProtection,
    required this.isCanCreate,
  });

  factory EcnFeatureEntity.fromJson(Map<String, dynamic> json) {
    return _$EcnFeatureEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$EcnFeatureEntityToJson(this);
}
