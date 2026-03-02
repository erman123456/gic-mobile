import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'request_form_detail_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class RequestFormDetailEntity {
  final String description;
  final String tncDescription;
  final String tncLink;
  final String mt5VersionDescription;
  final String mt5AndroidLink;
  final String mt5IosLink;
  final String currencyDescription;
  final String leverageDescription;
  final String transactionApplicationAccountLink;

  final List<ItemEntity> mt5Option;
  final List<ItemEntity> currencyOption;
  final List<ItemEntity> leverageOption;

  RequestFormDetailEntity({
    required this.description,
    required this.tncDescription,
    required this.tncLink,
    required this.mt5VersionDescription,
    required this.mt5AndroidLink,
    required this.mt5IosLink,
    required this.currencyDescription,
    required this.leverageDescription,
    required this.transactionApplicationAccountLink,
    required this.mt5Option,
    required this.currencyOption,
    required this.leverageOption,
  });

  factory RequestFormDetailEntity.fromJson(Map<String, dynamic> json) {
    return _$RequestFormDetailEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$RequestFormDetailEntityToJson(this);
}
