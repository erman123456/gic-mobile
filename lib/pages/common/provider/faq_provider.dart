import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/common/entity/faq_list_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum FAQEndpoint {
  getFaq,
}

class FAQRoute implements ApiRouteConfigurable {
  final FAQEndpoint endpoint;
  final String urlParams;

  FAQRoute(this.endpoint, {this.urlParams = ''});

  @override
  RequestOptions getConfig() {
    FAQEndpoint.getFaq;
    return RequestOptions(
      path: '/faqs/$urlParams',
      method: ApiMethod.get,
    );
  }
}

abstract class IFAQProvider {
  Future<Either<String?, List<FaqListEntity>>> getFaq({
    required String slugName,
  });
}

class FAQProvider implements IFAQProvider {
  final ApiClientService client;

  FAQProvider(this.client);

  // get class list
  @override
  Future<Either<String?, List<FaqListEntity>>> getFaq(
      {required String slugName}) async {
    final res = await client.requestList<FaqListEntity>(
      route: FAQRoute(FAQEndpoint.getFaq, urlParams: slugName),
      decodeData: (data) => FaqListEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }
}
