// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'followed_provider_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FollowedProviderEntity _$FollowedProviderEntityFromJson(
        Map<String, dynamic> json) =>
    FollowedProviderEntity(
      id: json['id'] as int,
      signalProviderCharge: (json['signal_provider_charge'] as num).toDouble(),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      nextBillAt: DateTime.parse(json['next_bill_at'] as String),
      lastSubscribeAt: DateTime.parse(json['last_subscribe_at'] as String),
      member: MemberEntity.fromJson(json['member'] as Map<String, dynamic>),
      signalProvider: ProviderDetailEntity.fromJson(
          json['signal_provider'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$FollowedProviderEntityToJson(
        FollowedProviderEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'signal_provider_charge': instance.signalProviderCharge,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'next_bill_at': instance.nextBillAt.toIso8601String(),
      'last_subscribe_at': instance.lastSubscribeAt.toIso8601String(),
      'member': instance.member.toJson(),
      'signal_provider': instance.signalProvider.toJson(),
    };

MemberEntity _$MemberEntityFromJson(Map<String, dynamic> json) => MemberEntity(
      id: json['id'] as int,
      firstName: json['first_name'] as String? ?? '',
      lastName: json['last_name'] as String? ?? '',
      profilePhotoPath: json['profile_photo_path'] as String? ?? '',
    );

Map<String, dynamic> _$MemberEntityToJson(MemberEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'profile_photo_path': instance.profilePhotoPath,
    };
