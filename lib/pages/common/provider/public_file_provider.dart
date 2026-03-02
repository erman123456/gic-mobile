import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/common/entity/public_file_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum PublicFileEndpoint {
  getPublicFile,
}

class PublicFileRoute implements ApiRouteConfigurable {
  final PublicFileEndpoint endpoint;

  PublicFileRoute(this.endpoint);

  @override
  RequestOptions getConfig() {
    PublicFileEndpoint.getPublicFile;
    return RequestOptions(
      path: '/public-files',
      method: ApiMethod.get,
    );
  }
}

abstract class IPublicFileProvider {
  Future<Either<String?, PublicFileEntity>> getPublicFile();
}

class PublicFileProvider implements IPublicFileProvider {
  final ApiClientService client;

  PublicFileProvider(this.client);

  // get class list
  @override
  Future<Either<String?, PublicFileEntity>> getPublicFile() async {
    final res = await client.request<PublicFileEntity>(
      route: PublicFileRoute(PublicFileEndpoint.getPublicFile),
      decodeData: (data) => PublicFileEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }
}
