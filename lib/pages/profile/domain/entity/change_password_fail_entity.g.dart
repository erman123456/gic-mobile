// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'change_password_fail_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChangePasswordFailEntity _$ChangePasswordFailEntityFromJson(
        Map<String, dynamic> json) =>
    ChangePasswordFailEntity(
      oldPassword: (json['old_password'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      newPassword: (json['new_password'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$ChangePasswordFailEntityToJson(
        ChangePasswordFailEntity instance) =>
    <String, dynamic>{
      'old_password': instance.oldPassword,
      'new_password': instance.newPassword,
    };
