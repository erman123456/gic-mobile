import 'package:json_annotation/json_annotation.dart';

part 'amount_recommendation_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class AmountRecommendationEntity {
  final List<AmountEntity> idr;
  final List<AmountEntity> gict;
  final MinAmountEntity minimumAmount;

  AmountRecommendationEntity({
    required this.idr,
    required this.gict,
    required this.minimumAmount,
  });

  factory AmountRecommendationEntity.fromJson(Map<String, dynamic> json) {
    return _$AmountRecommendationEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AmountRecommendationEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class AmountEntity {
  final int id;
  final double amount;

  AmountEntity({
    required this.id,
    required this.amount,
  });

  factory AmountEntity.fromJson(Map<String, dynamic> json) {
    return _$AmountEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AmountEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class MinAmountEntity {
  final double gict;
  final double idr;

  MinAmountEntity({
    required this.gict,
    required this.idr,
  });

  factory MinAmountEntity.fromJson(Map<String, dynamic> json) {
    return _$MinAmountEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MinAmountEntityToJson(this);
}
