import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/common/entity/request_otp_entity.dart';
import 'package:gic_mobile/pages/profile/domain/entity/profile_support_entity.dart';
import 'package:gic_mobile/pages/profile/domain/entity/social_media_entity.dart';
import 'package:gic_mobile/pages/profile/domain/entity/user_info_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_response.dart';
import 'package:gic_mobile/shared/api/api_route.dart';
import 'package:gic_mobile/shared/utils.dart';

enum UserInfoEndpoint {
  getUserInfo,
  deleteBankAccount,
  logout,
  changePhotoProfile,
  getProfileSupport,
  getCommunity,
  getSocialMedia,
  deleteUserAccount,
  sendOtpEmailDeleteAccount,
  sendOtpPhoneDeleteAccount,
}

class UserInfoRoute implements ApiRouteConfigurable {
  final UserInfoEndpoint endpoint;

  UserInfoRoute(this.endpoint);

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case UserInfoEndpoint.getUserInfo:
        return RequestOptions(
          path: '/user/user-info',
          method: ApiMethod.get,
        );
      case UserInfoEndpoint.deleteBankAccount:
        return RequestOptions(
          path: '/user/settings/bank',
          method: ApiMethod.delete,
        );

      case UserInfoEndpoint.logout:
        return RequestOptions(
          path: '/auth/logout',
          method: ApiMethod.post,
        );
      case UserInfoEndpoint.changePhotoProfile:
        return RequestOptions(
          path: '/user/change-profile-pict',
          method: ApiMethod.post,
        );
      case UserInfoEndpoint.getProfileSupport:
        return RequestOptions(
          path: '/media-link/help-and-support',
          method: ApiMethod.get,
        );
      case UserInfoEndpoint.getCommunity:
        return RequestOptions(
          path: '/media-link/community',
          method: ApiMethod.get,
        );
      case UserInfoEndpoint.getSocialMedia:
        return RequestOptions(
          path: '/media-link/social-media',
          method: ApiMethod.get,
        );
      case UserInfoEndpoint.deleteUserAccount:
        return RequestOptions(
          path: '/user/settings/delete-account',
          method: ApiMethod.post,
        );
      case UserInfoEndpoint.sendOtpEmailDeleteAccount:
        return RequestOptions(
          path: '/user/settings/delete-account/email-otp',
          method: ApiMethod.post,
        );
      case UserInfoEndpoint.sendOtpPhoneDeleteAccount:
        return RequestOptions(
          path: '/user/settings/delete-account/sms-otp',
          method: ApiMethod.post,
        );
    }
  }
}

abstract class IUserInfoProvider {
  Future<Either<String?, UserInfoEntity>> getUserInfo();

  Future changePhotoProfile({required String photoPath});

  Future<Either<String?, void>> logout({
    String? firebaseToken,
    String? oneSignalPlayerId,
  });

  Future<Either<String?, ProfileSupportEntity>> getProfileSupport();

  Future<Either<String?, List<CommunityAndSocialMediaEntity>>> getCommunity();

  Future<Either<String?, List<CommunityAndSocialMediaEntity>>> getSocialMedia();

  Future<Either<ErrorResponse?, void>> deleteUserAccount({
    required String smsOtpCode,
    required String emailOtpCode,
    required String reason,
  });

  Future<Either<String?, RequestOtpEntity>> sendOtpEmailDeleteAccount();

  Future<Either<String?, RequestOtpEntity>> sendOtpPhoneDeleteAccount({
    required int type,
  });
}

class UserInfoProvider implements IUserInfoProvider {
  final ApiClientService client;

  UserInfoProvider(this.client);

  @override
  Future<Either<String?, UserInfoEntity>> getUserInfo() async {
    final res = await client.request<UserInfoEntity>(
      route: UserInfoRoute(UserInfoEndpoint.getUserInfo),
      decodeData: (data) => UserInfoEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future changePhotoProfile({required String photoPath}) async {
    final profileImageCompress =
        await Utils.multipartFileFromFilePath(photoPath, isCompressed: true);
    final formData = FormData.fromMap({
      'profile_image': profileImageCompress,
    });
    final res = await client.requestIgnoreData(
      route: UserInfoRoute(UserInfoEndpoint.changePhotoProfile),
      data: formData,
    );

    return res.leftMap((l) => l?.dataFail);
  }

  @override
  Future<Either<String?, void>> logout({
    String? firebaseToken,
    String? oneSignalPlayerId,
  }) async {
    final data = FormData.fromMap({
      'firebase_token': firebaseToken,
      'one_signal_player_id': oneSignalPlayerId,
    });

    final res = await client.requestIgnoreData(
      route: UserInfoRoute(UserInfoEndpoint.logout),
      data: data,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, ProfileSupportEntity>> getProfileSupport() async {
    final res = await client.request<ProfileSupportEntity>(
      route: UserInfoRoute(UserInfoEndpoint.getProfileSupport),
      decodeData: (data) => ProfileSupportEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<CommunityAndSocialMediaEntity>>>
      getCommunity() async {
    final res = await client.requestList(
      route: UserInfoRoute(UserInfoEndpoint.getCommunity),
      decodeData: (data) => CommunityAndSocialMediaEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<CommunityAndSocialMediaEntity>>>
      getSocialMedia() async {
    final res = await client.requestList(
      route: UserInfoRoute(UserInfoEndpoint.getSocialMedia),
      decodeData: (data) => CommunityAndSocialMediaEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<ErrorResponse?, void>> deleteUserAccount({
    required String smsOtpCode,
    required String emailOtpCode,
    required String reason,
  }) async {
    final form = {
      "sms_otp_code": smsOtpCode,
      "email_otp_code": emailOtpCode,
      "reason": reason,
    };

    return await client.requestIgnoreData(
      route: UserInfoRoute(UserInfoEndpoint.deleteUserAccount),
      data: form,
    );
  }

  @override
  Future<Either<String?, RequestOtpEntity>> sendOtpEmailDeleteAccount() async {
    final res = await client.request<RequestOtpEntity>(
      route: UserInfoRoute(UserInfoEndpoint.sendOtpEmailDeleteAccount),
      decodeData: (data) => RequestOtpEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, RequestOtpEntity>> sendOtpPhoneDeleteAccount({
    required int type,
  }) async {
    final form = {
      "type": type,
    };

    final res = await client.request<RequestOtpEntity>(
      route: UserInfoRoute(UserInfoEndpoint.sendOtpPhoneDeleteAccount),
      decodeData: (data) => RequestOtpEntity.fromJson(data),
      data: form,
    );

    return res.leftMap((l) => l?.message);
  }
}
