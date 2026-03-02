// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_info_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserInfoEntity _$UserInfoEntityFromJson(Map<String, dynamic> json) =>
    UserInfoEntity(
      image: json['image'] as String? ?? '',
      email: json['email'] as String? ?? '',
      referralLink: json['referral_link'] as String? ?? '',
      firstName: json['first_name'] as String? ?? '',
      lastName: json['last_name'] as String? ?? '',
      phoneNumber: json['phone_number'] as String? ?? '',
      memberId: json['member_id'] as int? ?? -1,
      memberStatusId: json['member_status_id'] as int,
      memberStatus: json['member_status'] as String? ?? '',
      memberKycStatus: json['member_kyc_status'] as int,
      memberKycStatusName: json['member_kyc_status_name'] as String? ?? '',
      memberAdvancedVerificationStatus:
          json['member_advanced_verification_status'] as int,
      memberAdvancedVerificationStatusName:
          json['member_advanced_verification_status_name'] as String? ?? '',
      isEmailVerified: json['is_email_verified'] as bool,
      isOtpVerified: json['is_otp_verified'] as bool,
      isPinActive: json['is_pin_active'] as bool,
      isPushNotificationOn: json['is_push_notification_on'] as bool,
      notificationCount: json['notification_count'] as int,
      language: json['language'] as String,
    );

Map<String, dynamic> _$UserInfoEntityToJson(UserInfoEntity instance) =>
    <String, dynamic>{
      'image': instance.image,
      'email': instance.email,
      'referral_link': instance.referralLink,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'phone_number': instance.phoneNumber,
      'member_id': instance.memberId,
      'member_status_id': instance.memberStatusId,
      'member_status': instance.memberStatus,
      'member_kyc_status': instance.memberKycStatus,
      'member_kyc_status_name': instance.memberKycStatusName,
      'member_advanced_verification_status':
          instance.memberAdvancedVerificationStatus,
      'member_advanced_verification_status_name':
          instance.memberAdvancedVerificationStatusName,
      'is_email_verified': instance.isEmailVerified,
      'is_otp_verified': instance.isOtpVerified,
      'is_pin_active': instance.isPinActive,
      'is_push_notification_on': instance.isPushNotificationOn,
      'notification_count': instance.notificationCount,
      'language': instance.language,
    };
