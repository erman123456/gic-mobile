import 'package:json_annotation/json_annotation.dart';

part 'sample_image_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class SampleImageEntity {
  final String identitySampleImage;
  final String selfieSampleImage;

  SampleImageEntity({
    required this.identitySampleImage,
    required this.selfieSampleImage,
  });

  factory SampleImageEntity.fromJson(Map<String, dynamic> json) {
    return _$SampleImageEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$SampleImageEntityToJson(this);
}
