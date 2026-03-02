import 'package:json_annotation/json_annotation.dart';

part 'nft_attributes_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class NftAttributesEntity {
  final String traitType;
  final String value;

  NftAttributesEntity({
    required this.traitType,
    required this.value,
  });

  factory NftAttributesEntity.fromJson(Map<String, dynamic> json) {
    return _$NftAttributesEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$NftAttributesEntityToJson(this);
}
