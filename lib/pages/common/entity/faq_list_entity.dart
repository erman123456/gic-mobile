import 'package:json_annotation/json_annotation.dart';

part 'faq_list_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class FaqListEntity {
  final int faqId;
  final String title;
  final String body;

  FaqListEntity({
    required this.faqId,
    required this.title,
    required this.body,
  });

  factory FaqListEntity.fromJson(Map<String, dynamic> json) {
    return _$FaqListEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$FaqListEntityToJson(this);
}
