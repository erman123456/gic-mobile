import 'package:json_annotation/json_annotation.dart';

part 'nft_rarity_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class NftRarityEntity {
  final int id;
  final String name;
  final String image;
  final String imageGacha;

  NftRarityEntity({
    required this.id,
    required this.name,
    required this.image,
    required this.imageGacha,
  });

  factory NftRarityEntity.fromJson(Map<String, dynamic> json) {
    return _$NftRarityEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$NftRarityEntityToJson(this);
}
