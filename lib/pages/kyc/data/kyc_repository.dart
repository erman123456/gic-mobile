import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/common/entity/info_guide_entity.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/common/provider/info_guide_provider.dart';
import 'package:gic_mobile/pages/kyc/data/kyc_provider.dart';
import 'package:gic_mobile/pages/kyc/domain/entity/kyc_entity.dart';
import 'package:gic_mobile/pages/kyc/domain/entity/sample_image_entity.dart';
import 'package:gic_mobile/shared/api/api_response.dart';

abstract class IKycRepository {
  Future<Either<String?, List<ItemEntity>>> getIdentityOptionList();

  Future<Either<String?, SampleImageEntity>> getSampleImage();

  Future<Either<String?, InfoGuideEntity>> getGuideId();

  Future<Either<String?, InfoGuideEntity>> getGuideSelfie();

  Future<Either<String?, KycEntity>> getKyc();

  Future<Either<ErrorResponse?, void>> sendKyc({
    required String identityNumber,
    required int identityOption,
    required String nameIdentityCard,
    required String? identityPhotoPath,
    required String? selfiePhotoPath,
  });
}

class KycRepository implements IKycRepository {
  final IKycProvider kycProvider;
  final IInfoGuideProvider infoGuideProvider;

  KycRepository(
    this.kycProvider,
    this.infoGuideProvider,
  );

  @override
  Future<Either<String?, List<ItemEntity>>> getIdentityOptionList() {
    return kycProvider.getIdentityOptionList();
  }

  @override
  Future<Either<String?, SampleImageEntity>> getSampleImage() {
    return kycProvider.getSampleImage();
  }

  @override
  Future<Either<String?, InfoGuideEntity>> getGuideId() {
    return infoGuideProvider.getGuideInfo(slugName: 'kyc-guide-id');
  }

  @override
  Future<Either<String?, InfoGuideEntity>> getGuideSelfie() {
    return infoGuideProvider.getGuideInfo(slugName: 'kyc-guide-selfie');
  }

  @override
  Future<Either<String?, KycEntity>> getKyc() {
    return kycProvider.getKyc();
  }

  @override
  Future<Either<ErrorResponse?, void>> sendKyc({
    required String identityNumber,
    required int identityOption,
    required String nameIdentityCard,
    required String? identityPhotoPath,
    required String? selfiePhotoPath,
  }) async {
    return kycProvider.sendKyc(
      identityNumber: identityNumber,
      identityOption: identityOption,
      nameIdentityCard: nameIdentityCard,
      identityPhotoPath: identityPhotoPath,
      selfiePhotoPath: selfiePhotoPath,
    );
  }
}
