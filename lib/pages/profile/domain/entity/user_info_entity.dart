import 'package:json_annotation/json_annotation.dart';

part 'user_info_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class UserInfoEntity {
  @JsonKey(defaultValue: '')
  final String image;
  @JsonKey(defaultValue: '')
  final String email;
  @JsonKey(defaultValue: '')
  final String referralLink;
  @JsonKey(defaultValue: '')
  final String firstName;
  @JsonKey(defaultValue: '')
  final String lastName;
  @JsonKey(defaultValue: '')
  final String phoneNumber;

  @JsonKey(defaultValue: -1)
  final int memberId;

  final int memberStatusId;
  @JsonKey(defaultValue: '')
  final String memberStatus;

  final int memberKycStatus;
  @JsonKey(defaultValue: '')
  final String memberKycStatusName;

  final int memberAdvancedVerificationStatus;
  @JsonKey(defaultValue: '')
  final String memberAdvancedVerificationStatusName;

  final bool isEmailVerified;
  final bool isOtpVerified;
  final bool isPinActive;
  final bool isPushNotificationOn;

  final int notificationCount;

  final String language;

  UserInfoEntity({
    required this.image,
    required this.email,
    required this.referralLink,
    required this.firstName,
    required this.lastName,
    required this.phoneNumber,
    required this.memberId,
    required this.memberStatusId,
    required this.memberStatus,
    required this.memberKycStatus,
    required this.memberKycStatusName,
    required this.memberAdvancedVerificationStatus,
    required this.memberAdvancedVerificationStatusName,
    required this.isEmailVerified,
    required this.isOtpVerified,
    required this.isPinActive,
    required this.isPushNotificationOn,
    required this.notificationCount,
    required this.language,
  });

  factory UserInfoEntity.fromJson(Map<String, dynamic> json) {
    return _$UserInfoEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$UserInfoEntityToJson(this);
}
