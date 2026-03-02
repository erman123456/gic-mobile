import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/common/entity/info_guide_entity.dart';
import 'package:gic_mobile/pages/common/provider/info_guide_provider.dart';
import 'package:gic_mobile/pages/profile/data/provider/support_provider.dart';
import 'package:gic_mobile/pages/profile/domain/entity/profile_support_entity.dart';

abstract class ISupportRepository {
  Future<Either<String?, ProfileSupportEntity>> getProfileSupport();
  Future<Either<String?, InfoGuideEntity>> getPrivacyPolicy();
  Future<Either<String?, InfoGuideEntity>> getFaq();
}

class SupportRepository implements ISupportRepository {
  final ISupportProvider supportProvider;
  final IInfoGuideProvider infoGuideProvider;

  SupportRepository(
    this.supportProvider,
    this.infoGuideProvider,
  );

  @override
  Future<Either<String?, ProfileSupportEntity>> getProfileSupport() async {
    return supportProvider.getProfileSupport();
  }

  @override
  Future<Either<String?, InfoGuideEntity>> getPrivacyPolicy() {
    return infoGuideProvider.getGuideInfo(slugName: 'privacy-policy');
  }

  @override
  Future<Either<String?, InfoGuideEntity>> getFaq() {
    return infoGuideProvider.getGuideInfo(slugName: 'faq');
  }
}
