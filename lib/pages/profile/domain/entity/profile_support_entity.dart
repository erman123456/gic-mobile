import 'package:json_annotation/json_annotation.dart';

part 'profile_support_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ProfileSupportEntity {
  final String faq;
  final String whatsapp;
  final String privacyPolicy;
  final String termsAndCondition;

  ProfileSupportEntity({
    required this.faq,
    required this.whatsapp,
    required this.privacyPolicy,
    required this.termsAndCondition,
  });

  factory ProfileSupportEntity.fromJson(Map<String, dynamic> json) {
    return _$ProfileSupportEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ProfileSupportEntityToJson(this);
}
