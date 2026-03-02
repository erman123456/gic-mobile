import 'package:json_annotation/json_annotation.dart';

part 'kyc_fail_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class KycFailEntity {
  final List<String>? idNumber;

  KycFailEntity({
    required this.idNumber,
  });

  factory KycFailEntity.fromJson(Map<String, dynamic> json) {
    return _$KycFailEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$KycFailEntityToJson(this);
}
