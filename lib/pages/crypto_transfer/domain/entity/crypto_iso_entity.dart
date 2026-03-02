import 'package:json_annotation/json_annotation.dart';

part 'crypto_iso_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class CryptoIsoEntity {
  final int id;
  final String iso;
  final String name;
  final String subtitle;
  final String leading;

  CryptoIsoEntity({
    required this.id,
    required this.iso,
    required this.name,
    required this.subtitle,
    required this.leading,
  });

  factory CryptoIsoEntity.fromJson(Map<String, dynamic> json) {
    return _$CryptoIsoEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$CryptoIsoEntityToJson(this);
}
