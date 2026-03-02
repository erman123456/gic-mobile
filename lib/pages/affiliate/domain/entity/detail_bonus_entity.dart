import 'package:json_annotation/json_annotation.dart';

part 'detail_bonus_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class DetailBonusEntity {
  final List<DetailBonusItemEntity> records;

  DetailBonusEntity({required this.records});

  factory DetailBonusEntity.fromJson(Map<String, dynamic> json) {
    return _$DetailBonusEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$DetailBonusEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class DetailBonusItemEntity {
  final int batch;
  final num bonus;
  final DateTime payTime;

  DetailBonusItemEntity({
    required this.batch,
    required this.bonus,
    required this.payTime,
  });

  factory DetailBonusItemEntity.fromJson(Map<String, dynamic> json) {
    return _$DetailBonusItemEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$DetailBonusItemEntityToJson(this);
}
