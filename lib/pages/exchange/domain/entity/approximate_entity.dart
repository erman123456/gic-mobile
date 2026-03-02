import 'package:json_annotation/json_annotation.dart';

part 'approximate_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ApproximateEntity {
  final double approximateValue;

  ApproximateEntity({
    required this.approximateValue,
  });

  factory ApproximateEntity.fromJson(Map<String, dynamic> json) {
    return _$ApproximateEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ApproximateEntityToJson(this);
}
