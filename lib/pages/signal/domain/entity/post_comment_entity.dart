import 'package:json_annotation/json_annotation.dart';

part 'post_comment_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class PostCommentEntity {
  final int id;
  final int signalPostId;
  final int memberId;
  final MemberEntity member;
  final String commentBody;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final bool isCanDelete;

  PostCommentEntity({
    required this.id,
    required this.signalPostId,
    required this.memberId,
    required this.member,
    required this.commentBody,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedAt,
    required this.isCanDelete,
  });

  factory PostCommentEntity.fromJson(Map<String, dynamic> json) {
    return _$PostCommentEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$PostCommentEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class MemberEntity {
  final int id;
  final String firstName;
  final String lastName;
  final String profilePhotoPath;
  final String fullName;

  MemberEntity({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.profilePhotoPath,
    required this.fullName,
  });

  factory MemberEntity.fromJson(Map<String, dynamic> json) {
    return _$MemberEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MemberEntityToJson(this);
}
