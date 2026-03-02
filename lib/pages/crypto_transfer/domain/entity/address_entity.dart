import 'package:json_annotation/json_annotation.dart';

part 'address_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class AddressEntity {
  final String address;

  AddressEntity({
    required this.address,
  });

  factory AddressEntity.fromJson(Map<String, dynamic> json) {
    return _$AddressEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AddressEntityToJson(this);
}
