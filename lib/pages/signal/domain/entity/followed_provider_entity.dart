import 'package:gic_mobile/pages/signal/domain/entity/provider_detail_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'followed_provider_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class FollowedProviderEntity {
  final int id;
  final double signalProviderCharge;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime nextBillAt;
  final DateTime lastSubscribeAt;
  final MemberEntity member;
  final ProviderDetailEntity signalProvider;

  FollowedProviderEntity({
    required this.id,
    required this.signalProviderCharge,
    required this.createdAt,
    required this.updatedAt,
    required this.nextBillAt,
    required this.lastSubscribeAt,
    required this.member,
    required this.signalProvider,
  });

  factory FollowedProviderEntity.fromJson(Map<String, dynamic> json) {
    return _$FollowedProviderEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$FollowedProviderEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class MemberEntity {
  final int id;

  @JsonKey(defaultValue: '')
  final String firstName;

  @JsonKey(defaultValue: '')
  final String lastName;

  @JsonKey(defaultValue: '')
  final String profilePhotoPath;

  MemberEntity({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.profilePhotoPath,
  });

  factory MemberEntity.fromJson(Map<String, dynamic> json) {
    return _$MemberEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MemberEntityToJson(this);
}
