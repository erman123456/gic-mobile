import 'package:json_annotation/json_annotation.dart';

part 'post_entity.g.dart';


@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class PostEntity {
  final int id;
  final String title;
  final String author;
  final String image;
  final String link;
  final String publishedAt;

  PostEntity({
    required this.id,
    required this.title,
    required this.author,
    required this.image,
    required this.link,
    required this.publishedAt,
  });

  factory PostEntity.fromJson(Map<String, dynamic> json) {
    return _$PostEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$PostEntityToJson(this);
}
