import 'package:json_annotation/json_annotation.dart';

part 'call_to_action_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class CallToActionEntity {
  final String title;
  final String image;
  final String urlLink;
  final bool isNeedLogin;

  CallToActionEntity({
    required this.title,
    required this.image,
    required this.urlLink,
    required this.isNeedLogin,
  });

  factory CallToActionEntity.fromJson(Map<String, dynamic> json) {
    return _$CallToActionEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$CallToActionEntityToJson(this);
}
