import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/profile/domain/entity/device_list_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_response.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum PasswordEndpoint {
  changePassword,
  getDeviceList,
}

class PasswordRoute implements ApiRouteConfigurable {
  final PasswordEndpoint endpoint;
  final String urlParams;

  PasswordRoute(this.endpoint, {this.urlParams = ''});

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case PasswordEndpoint.changePassword:
        return RequestOptions(
          path: '/user/change-password',
          method: ApiMethod.post,
        );
      case PasswordEndpoint.getDeviceList:
        return RequestOptions(
          path: '/user/device-logs',
          method: ApiMethod.get,
        );
    }
  }
}

abstract class IPasswordProvider {
  Future<Either<ErrorResponse?, void>> changePassword({
    required String oldPassword,
    required String newPassword,
  });

  Future<Either<String?, List<DeviceListItemEntity>>> getDeviceList({
    required int page,
  });
}

class PasswordProvider implements IPasswordProvider {
  final ApiClientService client;

  PasswordProvider(this.client);

  @override
  Future<Either<ErrorResponse?, void>> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    final data = {
      'old_password': oldPassword,
      'new_password': newPassword,
    };

    final formData = FormData.fromMap(data);

    return client.requestIgnoreData<void>(
      route: PasswordRoute(PasswordEndpoint.changePassword),
      data: formData,
    );
  }

  @override
  Future<Either<String?, List<DeviceListItemEntity>>> getDeviceList({
    required int page,
  }) async {
    final formData = {
      'page': page,
      'limit': 10,
    };

    final res = await client.requestRecords<DeviceListItemEntity>(
      route: PasswordRoute(PasswordEndpoint.getDeviceList),
      decodeData: (data) => DeviceListItemEntity.fromJson(data),
      queryParams: formData,
    );
    return res.leftMap((l) => l?.message);
  }
}
