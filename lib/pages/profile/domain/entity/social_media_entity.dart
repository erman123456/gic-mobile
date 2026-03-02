import 'package:json_annotation/json_annotation.dart';

part 'social_media_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class CommunityAndSocialMediaEntity {
  final String title;
  final String subtitle;
  final String? description;
  final String link;
  final String image;

  CommunityAndSocialMediaEntity({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.link,
    required this.image,
  });

  factory CommunityAndSocialMediaEntity.fromJson(Map<String, dynamic> json) {
    return _$CommunityAndSocialMediaEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$CommunityAndSocialMediaEntityToJson(this);
}
