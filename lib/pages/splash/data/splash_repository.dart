import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/common/entity/item_detailed_entity.dart';
import 'package:gic_mobile/pages/splash/data/splash_provider.dart';

abstract class ISplashRepository {
  Future<Either<String?, List<ItemDetailedEntity>>> getSplashInfo();

  Future<Either<String?, void>> sendAppVersion({
    required String appVersion,
  });
}

class SplashRepository implements ISplashRepository {
  final ISplashProvider provider;

  SplashRepository(
    this.provider,
  );

  @override
  Future<Either<String?, List<ItemDetailedEntity>>> getSplashInfo() {
    return provider.getSplashInfo();
  }

  @override
  Future<Either<String?, void>> sendAppVersion({
    required String appVersion,
  }) {
    return provider.sendAppVersion(appVersion: appVersion);
  }
}
