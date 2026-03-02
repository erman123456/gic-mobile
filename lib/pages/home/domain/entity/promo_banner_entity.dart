import 'package:json_annotation/json_annotation.dart';

part 'promo_banner_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class PromoBannerEntity {
  final List<PromoBannerItem> records;

  PromoBannerEntity({
    required this.records,
  });

  factory PromoBannerEntity.fromJson(Map<String, dynamic> json) {
    return _$PromoBannerEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$PromoBannerEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class PromoBannerItem {
  @JsonKey()
  int id;
  String title;
  String imagePath;
  String description;

  PromoBannerItem({
    required this.id,
    required this.title,
    required this.imagePath,
    required this.description,
  });

  factory PromoBannerItem.fromJson(Map<String, dynamic> json) {
    return _$PromoBannerItemFromJson(json);
  }

  Map<String, dynamic> toJson() => _$PromoBannerItemToJson(this);
}
