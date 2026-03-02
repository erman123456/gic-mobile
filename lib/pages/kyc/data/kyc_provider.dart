import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/kyc/domain/entity/kyc_entity.dart';
import 'package:gic_mobile/pages/kyc/domain/entity/sample_image_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_response.dart';
import 'package:gic_mobile/shared/api/api_route.dart';
import 'package:gic_mobile/shared/utils.dart';

enum KycEndpoint {
  getIdentityOptionList,
  getSampleImage,
  getKyc,
  sendKyc,
}

class KycRoute implements ApiRouteConfigurable {
  final KycEndpoint endpoint;

  KycRoute(this.endpoint);

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case KycEndpoint.getIdentityOptionList:
        return RequestOptions(
          path: '/user/kyc/identity-type',
          method: ApiMethod.get,
        );
      case KycEndpoint.getSampleImage:
        return RequestOptions(
          path: '/user/kyc/sample-images',
          method: ApiMethod.get,
        );
      case KycEndpoint.getKyc:
        return RequestOptions(
          path: '/user/kyc',
          method: ApiMethod.get,
        );
      case KycEndpoint.sendKyc:
        return RequestOptions(
          path: '/user/kyc',
          method: ApiMethod.post,
        );
    }
  }
}

abstract class IKycProvider {
  Future<Either<String?, List<ItemEntity>>> getIdentityOptionList();

  Future<Either<String?, SampleImageEntity>> getSampleImage();

  Future<Either<String?, KycEntity>> getKyc();

  Future<Either<ErrorResponse?, void>> sendKyc({
    required String identityNumber,
    required int identityOption,
    required String nameIdentityCard,
    required String? identityPhotoPath,
    required String? selfiePhotoPath,
  });
}

class KycProvider implements IKycProvider {
  final ApiClientService client;

  KycProvider(this.client);

  @override
  Future<Either<String?, List<ItemEntity>>> getIdentityOptionList() async {
    final res = await client.requestList<ItemEntity>(
      route: KycRoute(KycEndpoint.getIdentityOptionList),
      decodeData: (data) => ItemEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, SampleImageEntity>> getSampleImage() async {
    final res = await client.request<SampleImageEntity>(
      route: KycRoute(KycEndpoint.getSampleImage),
      decodeData: (data) => SampleImageEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, KycEntity>> getKyc() async {
    final res = await client.request<KycEntity>(
      route: KycRoute(KycEndpoint.getKyc),
      decodeData: (data) => KycEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<ErrorResponse?, void>> sendKyc({
    required String identityNumber,
    required int identityOption,
    required String nameIdentityCard,
    required String? identityPhotoPath,
    required String? selfiePhotoPath,
  }) async {
    final identityFileFile = identityPhotoPath != null
        ? await Utils.multipartFileFromFilePath(identityPhotoPath)
        : null;

    final selfieFile = selfiePhotoPath != null
        ? await Utils.multipartFileFromFilePath(selfiePhotoPath)
        : null;

    final formData = FormData.fromMap({
      'identity_name': nameIdentityCard,
      'id_type': identityOption,
      'id_number': identityNumber,
      'id_photo': identityFileFile,
      'selfie_photo': selfieFile,
    });

    final res = await client.requestIgnoreData(
      route: KycRoute(KycEndpoint.sendKyc),
      contentType: Headers.formUrlEncodedContentType,
      data: formData,
    );

    return res;
  }
}
