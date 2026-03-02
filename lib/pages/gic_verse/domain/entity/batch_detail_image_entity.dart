import 'package:gic_mobile/pages/gic_verse/domain/entity/nft_rarity_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'batch_detail_image_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class BatchDetailImageEntity {
  final int id;
  final String image;
  final NftRarityEntity marketRarity;

  BatchDetailImageEntity({
    required this.id,
    required this.image,
    required this.marketRarity,
  });

  factory BatchDetailImageEntity.fromJson(Map<String, dynamic> json) {
    return _$BatchDetailImageEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$BatchDetailImageEntityToJson(this);
}
