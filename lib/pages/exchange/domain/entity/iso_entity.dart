import 'package:json_annotation/json_annotation.dart';

part 'iso_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class IsoEntity {
  final String iso;
  final String name;

  IsoEntity({
    required this.iso,
    required this.name,
  });

  factory IsoEntity.fromJson(Map<String, dynamic> json) {
    return _$IsoEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$IsoEntityToJson(this);
}
