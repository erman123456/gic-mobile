import 'package:gic_mobile/pages/gic_verse/domain/entity/trait_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'my_free_nft_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class MyFreeNftEntity {
  @JsonKey(defaultValue: -1)
  final int id;

  final String name;
  final String image;
  final String philosophy;
  final List<TraitEntity> attributes;

  MyFreeNftEntity({
    required this.id,
    required this.name,
    required this.image,
    required this.philosophy,
    required this.attributes,
  });

  factory MyFreeNftEntity.fromJson(Map<String, dynamic> json) {
    return _$MyFreeNftEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MyFreeNftEntityToJson(this);
}
