import 'package:json_annotation/json_annotation.dart';

part 'slide_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class SlideEntity {
  final List<SlideItem> records;

  SlideEntity({
    required this.records,
  });

  factory SlideEntity.fromJson(Map<String, dynamic> json) {
    return _$SlideEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$SlideEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class SlideItem {
  @JsonKey()
  int id;

  String title;
  String author;

  @JsonKey(name: 'image')
  String imageUrl;

  String link;
  DateTime publishedAt;

  SlideItem({
    required this.id,
    required this.title,
    required this.author,
    required this.imageUrl,
    required this.link,
    required this.publishedAt,
  });

  factory SlideItem.fromJson(Map<String, dynamic> json) {
    return _$SlideItemFromJson(json);
  }

  Map<String, dynamic> toJson() => _$SlideItemToJson(this);
}
