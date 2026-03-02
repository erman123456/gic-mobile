import 'package:json_annotation/json_annotation.dart';

part 'promo_banner_detail_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class PromoBannerDetailEntity {
  final String imagePath;
  final String title;
  final String description;

  PromoBannerDetailEntity({
    required this.imagePath,
    required this.title,
    required this.description,
  });

  factory PromoBannerDetailEntity.fromJson(Map<String, dynamic> json) {
    return _$PromoBannerDetailEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$PromoBannerDetailEntityToJson(this);
}
