import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/common/entity/option_date_filter_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum OptionDateFilterEndpoint {
  getOptionDateFilter
}

class OptionDateFilterRoute implements ApiRouteConfigurable {
  final OptionDateFilterEndpoint endpoint;
  final String params;

  OptionDateFilterRoute(this.endpoint, {this.params = ''});

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case OptionDateFilterEndpoint.getOptionDateFilter:
        return RequestOptions(
          path: '/option/date-filter',
          method: ApiMethod.get,
        );
    }
  }
}

abstract class IOptionDateFilterProvider {
  Future<Either<String?, List<OptionDateFilterEntity>>> getOptionDateFilter();
}

class OptionDateFilterProvider implements IOptionDateFilterProvider {
  final ApiClientService client;

  OptionDateFilterProvider(this.client);

  @override
  Future<Either<String?, List<OptionDateFilterEntity>>> getOptionDateFilter() async {
    final res = await client.requestList<OptionDateFilterEntity>(
      route: OptionDateFilterRoute(
        OptionDateFilterEndpoint.getOptionDateFilter,
      ),
      decodeData: (data) => OptionDateFilterEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }
}
