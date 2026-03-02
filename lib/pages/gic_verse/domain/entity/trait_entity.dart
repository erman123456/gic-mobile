import 'package:json_annotation/json_annotation.dart';

part 'trait_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class TraitEntity {
  final String traitType;
  final String value;

  TraitEntity({
    required this.traitType,
    required this.value,
  });

  factory TraitEntity.fromJson(Map<String, dynamic> json) {
    return _$TraitEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$TraitEntityToJson(this);
}
