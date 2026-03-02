import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/common/entity/app_features_entity.dart';
import 'package:gic_mobile/pages/common/provider/app_features_provider.dart';

abstract class IAppFeaturesRepository {
  Future<Either<String?, AppFeaturesEntity>> getAppFeatures({
    required String slug,
  });

  Future<Either<String?, List<AppFeaturesEntity>>> getAppFeaturesAll();
}

class AppFeaturesRepository implements IAppFeaturesRepository {
  final IAppFeaturesProvider appFeaturesProvider;

  AppFeaturesRepository(
    this.appFeaturesProvider,
  );

  @override
  Future<Either<String?, AppFeaturesEntity>> getAppFeatures(
      {required String slug}) {
    return appFeaturesProvider.getAppFeatures(slug: slug);
  }

  @override
  Future<Either<String?, List<AppFeaturesEntity>>> getAppFeaturesAll() {
    return appFeaturesProvider.getAppFeaturesAll();
  }
}
