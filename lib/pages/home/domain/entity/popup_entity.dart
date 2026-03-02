import 'package:json_annotation/json_annotation.dart';

part 'popup_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class PopUpEntity {
  final int id;
  final String image;
  final String bannerImage;
  final bool isWebview;
  final String webviewUrl;
  final String title;
  final String description;

  PopUpEntity({
    required this.id,
    required this.image,
    required this.bannerImage,
    required this.isWebview,
    required this.webviewUrl,
    required this.title,
    required this.description,
  });

  factory PopUpEntity.fromJson(Map<String, dynamic> json) {
    return _$PopUpEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$PopUpEntityToJson(this);
}
