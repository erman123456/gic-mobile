// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'filter_list_option_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FilterListOptionEntity _$FilterListOptionEntityFromJson(
        Map<String, dynamic> json) =>
    FilterListOptionEntity(
      gain: (json['gain'] as List<dynamic>)
          .map((e) => ItemEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalFollower: (json['total_follower'] as List<dynamic>)
          .map((e) => ItemEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FilterListOptionEntityToJson(
        FilterListOptionEntity instance) =>
    <String, dynamic>{
      'gain': instance.gain.map((e) => e.toJson()).toList(),
      'total_follower': instance.totalFollower.map((e) => e.toJson()).toList(),
    };
