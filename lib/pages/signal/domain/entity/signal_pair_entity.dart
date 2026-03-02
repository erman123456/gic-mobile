import 'package:json_annotation/json_annotation.dart';

part 'signal_pair_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class SignalPairEntity {
  final int id;
  final String name;

  @JsonKey(defaultValue: '')
  final String description;

  SignalPairEntity({
    required this.id,
    required this.name,
    required this.description,
  });

  factory SignalPairEntity.fromJson(Map<String, dynamic> json) {
    return _$SignalPairEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$SignalPairEntityToJson(this);
}
