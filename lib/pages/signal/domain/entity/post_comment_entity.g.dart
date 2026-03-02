// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_comment_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostCommentEntity _$PostCommentEntityFromJson(Map<String, dynamic> json) =>
    PostCommentEntity(
      id: json['id'] as int,
      signalPostId: json['signal_post_id'] as int,
      memberId: json['member_id'] as int,
      member: MemberEntity.fromJson(json['member'] as Map<String, dynamic>),
      commentBody: json['comment_body'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      deletedAt: json['deleted_at'] == null
          ? null
          : DateTime.parse(json['deleted_at'] as String),
      isCanDelete: json['is_can_delete'] as bool,
    );

Map<String, dynamic> _$PostCommentEntityToJson(PostCommentEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'signal_post_id': instance.signalPostId,
      'member_id': instance.memberId,
      'member': instance.member.toJson(),
      'comment_body': instance.commentBody,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'deleted_at': instance.deletedAt?.toIso8601String(),
      'is_can_delete': instance.isCanDelete,
    };

MemberEntity _$MemberEntityFromJson(Map<String, dynamic> json) => MemberEntity(
      id: json['id'] as int,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      profilePhotoPath: json['profile_photo_path'] as String,
      fullName: json['full_name'] as String,
    );

Map<String, dynamic> _$MemberEntityToJson(MemberEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'profile_photo_path': instance.profilePhotoPath,
      'full_name': instance.fullName,
    };
