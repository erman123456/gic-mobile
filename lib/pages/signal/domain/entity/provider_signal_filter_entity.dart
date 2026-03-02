import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:json_annotation/json_annotation.dart';
part 'provider_signal_filter_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ProviderSignalFilterEntity {
  final List<ItemEntity> price;
  final List<ItemEntity> order;

  ProviderSignalFilterEntity({
    required this.price,
    required this.order,
  });

  factory ProviderSignalFilterEntity.fromJson(Map<String, dynamic> json) {
    return _$ProviderSignalFilterEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ProviderSignalFilterEntityToJson(this);
}
