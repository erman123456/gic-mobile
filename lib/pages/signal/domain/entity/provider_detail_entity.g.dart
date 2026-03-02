// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'provider_detail_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProviderDetailEntity _$ProviderDetailEntityFromJson(
        Map<String, dynamic> json) =>
    ProviderDetailEntity(
      id: json['id'] as int,
      status: ItemEntity.fromJson(json['status'] as Map<String, dynamic>),
      name: json['name'] as String,
      description: json['description'] as String,
      displayImage: json['display_image'] as String,
      subscriberCharge: (json['subscriber_charge'] as num).toDouble(),
      deleteReason: json['delete_reason'] as String,
      registeredAt: DateTime.parse(json['registered_at'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      subscriber: json['subscriber'] as int,
      signal: json['signal'] as int,
      isProviderOwner: json['is_provider_owner'] as bool,
      isSubscribed: json['is_subscribed'] as bool,
      isSubscribePending: json['is_subscribe_pending'] as bool,
      accuracy: json['accuracy'] as String,
      signalProviderType: ItemEntity.fromJson(
          json['signal_provider_type'] as Map<String, dynamic>),
      isCanUpdate: json['is_can_update'] as bool,
    );

Map<String, dynamic> _$ProviderDetailEntityToJson(
        ProviderDetailEntity instance) =>
    <String, dynamic>{
      'created_at': instance.createdAt.toIso8601String(),
      'registered_at': instance.registeredAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'signal_provider_type': instance.signalProviderType.toJson(),
      'status': instance.status.toJson(),
      'delete_reason': instance.deleteReason,
      'description': instance.description,
      'display_image': instance.displayImage,
      'name': instance.name,
      'is_provider_owner': instance.isProviderOwner,
      'is_subscribed': instance.isSubscribed,
      'is_subscribe_pending': instance.isSubscribePending,
      'id': instance.id,
      'signal': instance.signal,
      'subscriber': instance.subscriber,
      'accuracy': instance.accuracy,
      'subscriber_charge': instance.subscriberCharge,
      'is_can_update': instance.isCanUpdate,
    };
