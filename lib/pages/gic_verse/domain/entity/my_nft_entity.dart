import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/nft_rarity_entity.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/trait_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'my_nft_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class MyNftEntity {
  final int id;
  final int mmId;
  final String shares;
  final String edition;
  final String image;
  final String name;
  final bool isRarityNormal;
  final ItemEntity batch;
  final NftRarityEntity rarity;
  final ItemEntity accountType;

  final List<TraitEntity> attributes;

  MyNftEntity({
    required this.id,
    required this.mmId,
    required this.shares,
    required this.edition,
    required this.image,
    required this.name,
    required this.batch,
    required this.rarity,
    required this.isRarityNormal,
    required this.attributes,
    required this.accountType,
  });

  factory MyNftEntity.fromJson(Map<String, dynamic> json) {
    return _$MyNftEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MyNftEntityToJson(this);
}
