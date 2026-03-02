import 'package:json_annotation/json_annotation.dart';

part 'nft_batch_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class NftBatchEntity {
  final int id;
  final String name;

  NftBatchEntity({
    required this.id,
    required this.name,
  });

  factory NftBatchEntity.fromJson(Map<String, dynamic> json) {
    return _$NftBatchEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$NftBatchEntityToJson(this);
}
