import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/common/entity/app_features_entity.dart';
import 'package:gic_mobile/pages/common/entity/option_date_filter_entity.dart';
import 'package:gic_mobile/pages/common/provider/app_features_provider.dart';
import 'package:gic_mobile/pages/common/provider/option_date_filter_provider.dart';

abstract class ICommonRepository {
  Future<Either<String?, AppFeaturesEntity>> getAppFeatures({
    required String slug,
  });

  Future<Either<String?, List<OptionDateFilterEntity>>> getOptionDateFilter();

  Future<Either<String?, List<AppFeaturesEntity>>> getAppFeaturesAll();
}

class CommonRepository implements ICommonRepository {
  final IOptionDateFilterProvider option;
  final IAppFeaturesProvider appFeaturesProvider;

  CommonRepository(this.option, this.appFeaturesProvider);

  @override
  Future<Either<String?, List<OptionDateFilterEntity>>> getOptionDateFilter() {
    return option.getOptionDateFilter();
  }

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
