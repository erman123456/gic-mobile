import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'provider_detail_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ProviderDetailEntity {
  final DateTime createdAt;
  final DateTime registeredAt;
  final DateTime updatedAt;
  final ItemEntity signalProviderType;
  final ItemEntity status;
  final String deleteReason;
  final String description;
  final String displayImage;
  final String name;
  final bool isProviderOwner;
  final bool isSubscribed;
  final bool isSubscribePending;
  final int id;
  final int signal;
  final int subscriber;
  final String accuracy;
  final double subscriberCharge;
  final bool isCanUpdate;

  ProviderDetailEntity({
    required this.id,
    required this.status,
    required this.name,
    required this.description,
    required this.displayImage,
    required this.subscriberCharge,
    required this.deleteReason,
    required this.registeredAt,
    required this.createdAt,
    required this.updatedAt,
    required this.subscriber,
    required this.signal,
    required this.isProviderOwner,
    required this.isSubscribed,
    required this.isSubscribePending,
    required this.accuracy,
    required this.signalProviderType,
    required this.isCanUpdate,
  });

  factory ProviderDetailEntity.fromJson(Map<String, dynamic> json) {
    return _$ProviderDetailEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ProviderDetailEntityToJson(this);
}
