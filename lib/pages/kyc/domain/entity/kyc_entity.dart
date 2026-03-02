import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'kyc_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class KycEntity {
  final String identityName;
  final String identityNumber;
  final String selfieImage;
  final String identityImage;
  final ItemEntity identityType;

  @JsonKey(name: 'reject_msg')
  final String? rejectMessage;

  KycEntity({
    required this.identityName,
    required this.identityNumber,
    required this.selfieImage,
    required this.identityImage,
    required this.identityType,
    required this.rejectMessage,
  });

  factory KycEntity.fromJson(Map<String, dynamic> json) {
    return _$KycEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$KycEntityToJson(this);
}
