import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/common/entity/faq_list_entity.dart';
import 'package:gic_mobile/pages/common/provider/faq_provider.dart';

abstract class IFAQRepository {
  Future<Either<String?, List<FaqListEntity>>> getFaq({
    required String slugName,
  });
}

class FAQRepository implements IFAQRepository {
  final IFAQProvider faq;

  FAQRepository(
    this.faq,
  );

  @override
  Future<Either<String?, List<FaqListEntity>>> getFaq({
    required String slugName,
  }) {
    return faq.getFaq(slugName: slugName);
  }
}
