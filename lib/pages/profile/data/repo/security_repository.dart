import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/profile/domain/entity/device_list_entity.dart';
import 'package:gic_mobile/pages/profile/data/provider/password_provider.dart';
import 'package:gic_mobile/pages/profile/data/provider/user_info_provider.dart';
import 'package:gic_mobile/shared/api/api_response.dart';

abstract class ISecurityRepository {
  Future<Either<ErrorResponse?, void>> changePassword({
    required String oldPassword,
    required String newPassword,
  });

  Future<Either<String?, List<DeviceListItemEntity>>> getDeviceList({
    required int page,
  });
}

class SecurityRepository implements ISecurityRepository {
  final IPasswordProvider passwordProvider;
  final IUserInfoProvider userInfoProvider;

  SecurityRepository(this.passwordProvider, this.userInfoProvider);

  @override
  Future<Either<ErrorResponse?, void>> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    return passwordProvider.changePassword(
      oldPassword: oldPassword,
      newPassword: newPassword,
    );
  }

  @override
  Future<Either<String?, List<DeviceListItemEntity>>> getDeviceList({
    required int page,
  }) async {
    return passwordProvider.getDeviceList(page: page);
  }
}
