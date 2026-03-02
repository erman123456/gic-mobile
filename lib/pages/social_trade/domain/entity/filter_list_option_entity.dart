import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'filter_list_option_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class FilterListOptionEntity {
  final List<ItemEntity> gain;
  final List<ItemEntity> totalFollower;

  FilterListOptionEntity({
    required this.gain,
    required this.totalFollower,
  });

  factory FilterListOptionEntity.fromJson(Map<String, dynamic> json) {
    return _$FilterListOptionEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$FilterListOptionEntityToJson(this);
}
