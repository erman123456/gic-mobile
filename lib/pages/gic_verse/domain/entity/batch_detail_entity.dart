import 'package:gic_mobile/pages/gic_verse/domain/entity/batch_detail_image_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'batch_detail_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class BatchDetailEntity {
  final int id;
  final String name;
  final String philosophy;
  final List<BatchDetailImageEntity> batchDetailImages;

  BatchDetailEntity({
    required this.id,
    required this.name,
    required this.philosophy,
    required this.batchDetailImages,
  });

  factory BatchDetailEntity.fromJson(Map<String, dynamic> json) {
    return _$BatchDetailEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$BatchDetailEntityToJson(this);
}
