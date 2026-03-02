import 'package:json_annotation/json_annotation.dart';

part 'sosmed_status_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class SosmedStatusEntity {
  final StatusEntity google;
  final StatusEntity facebook;

  SosmedStatusEntity({
    required this.google,
    required this.facebook,
  });

  factory SosmedStatusEntity.fromJson(Map<String, dynamic> json) {
    return _$SosmedStatusEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$SosmedStatusEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class StatusEntity {
  final bool status;
  final int providerId;

  StatusEntity({
    required this.status,
    required this.providerId,
  });

  factory StatusEntity.fromJson(Map<String, dynamic> json) {
    return _$StatusEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$StatusEntityToJson(this);
}
