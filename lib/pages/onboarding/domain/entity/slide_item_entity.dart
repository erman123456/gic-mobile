import 'package:json_annotation/json_annotation.dart';

part 'slide_item_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class SlideItemEntity {
  final String title;
  final String body;
  final String englishTitle;
  final String englishBody;
  final String image;

  SlideItemEntity({
    required this.title,
    required this.body,
    required this.englishTitle,
    required this.englishBody,
    required this.image,
  });

  factory SlideItemEntity.fromJson(Map<String, dynamic> json) {
    return _$SlideItemEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$SlideItemEntityToJson(this);
}
