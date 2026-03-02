import 'package:json_annotation/json_annotation.dart';

part 'pin_correct_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class PinCorrectEntity {
  final bool isPinCorrect;

  PinCorrectEntity({
    required this.isPinCorrect,
  });

  factory PinCorrectEntity.fromJson(Map<String, dynamic> json) {
    return _$PinCorrectEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$PinCorrectEntityToJson(this);
}
