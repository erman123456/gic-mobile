import 'package:json_annotation/json_annotation.dart';

part 'pin_data_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class PinDataModel {

  @JsonKey(name: 'pin')
  String pin;

  PinDataModel({
    required this.pin,
  });

  factory PinDataModel.fromJson(Map<String, dynamic> json) =>
      _$PinDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$PinDataModelToJson(this);
}
