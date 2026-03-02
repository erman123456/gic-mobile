import 'package:gic_mobile/shared/json_utils.dart';
import 'package:json_annotation/json_annotation.dart';

part 'pin_status_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class PinStatusEntity {
  @JsonKey(fromJson: JsonUtils.boolFromInt, toJson: JsonUtils.boolToInt)
  final bool isPinActive;

  PinStatusEntity({
    required this.isPinActive,
  });

  factory PinStatusEntity.fromJson(Map<String, dynamic> json) {
    return _$PinStatusEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$PinStatusEntityToJson(this);
}
