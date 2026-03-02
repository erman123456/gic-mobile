import 'package:get/get.dart';
import 'package:json_annotation/json_annotation.dart';

part 'request_type_list_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class RequestTypeListEntity {
  final int id;
  final String key;
  final String name;
  final String description;
  final String imagePath;
  @JsonKey(ignore: true)
  late Rx<bool> isTrue;

  RequestTypeListEntity({
    required this.id,
    required this.key,
    required this.name,
    required this.description,
    required this.imagePath,
  });

  factory RequestTypeListEntity.fromJson(Map<String, dynamic> json) {
    return _$RequestTypeListEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$RequestTypeListEntityToJson(this);
}
