import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/signal/domain/entity/change_fee_notification_entity.dart';
import 'package:gic_mobile/pages/signal/domain/entity/change_fee_provider_entity.dart';
import 'package:gic_mobile/pages/signal/domain/entity/followed_provider_entity.dart';
import 'package:gic_mobile/pages/signal/domain/entity/provider_detail_entity.dart';
import 'package:gic_mobile/pages/signal/domain/entity/provider_signal_filter_entity.dart';
import 'package:gic_mobile/pages/signal/domain/entity/signal_pair_entity.dart';
import 'package:gic_mobile/pages/signal/domain/entity/subscribe_fee_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_route.dart';
import 'package:gic_mobile/shared/utils.dart';

enum SignalEndpoint {
  getProviderList,
  getProviderListWithFilter,
  getMyProviderList,
  getProviderDetail,
  getSubscribeFee,
  sendSubscribeProvider,
  sendUnsubscribeProvider,
  getSignalProviderType,
  getSignalType,
  getSignalPair,
  sendProviderRegister,
  sendProviderUpdateFee,
  sendProviderUpdateProfile,
  sendProviderDelete,
  getFollowedProvider,
  getSubscriberList,
  sendExecuteSignal,
  getExecuteTradeAccount,
  getChangeFeeNotification,
  getChangeFeeProvider,
  sendChangeFeeNotification,
  getProviderSignalFilter
}

class SignalRoute implements ApiRouteConfigurable {
  final SignalEndpoint endpoint;
  final String params;

  SignalRoute(this.endpoint, {this.params = ''});

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case SignalEndpoint.getProviderList:
        return RequestOptions(
          path: '/signal/providers',
          method: ApiMethod.get,
        );
      case SignalEndpoint.getProviderListWithFilter:
        return RequestOptions(
          path: '/signal/providers/search',
          method: ApiMethod.get,
        );
      case SignalEndpoint.getMyProviderList:
        return RequestOptions(
          path: '/user/signal/my-providers',
          method: ApiMethod.get,
        );
      case SignalEndpoint.getProviderDetail:
        return RequestOptions(
          path: "/signal/providers/$params",
          method: ApiMethod.get,
        );
      case SignalEndpoint.getSubscribeFee:
        return RequestOptions(
          path: "/user/signal/total-subscribe/$params",
          method: ApiMethod.get,
        );
      case SignalEndpoint.sendSubscribeProvider:
        return RequestOptions(
          path: "/user/signal/subscribe-provider",
          method: ApiMethod.post,
        );
      case SignalEndpoint.sendUnsubscribeProvider:
        return RequestOptions(
          path: "/user/signal/unsubscribe-provider",
          method: ApiMethod.post,
        );
      case SignalEndpoint.getSignalProviderType:
        return RequestOptions(
          path: "/signal/provider-types",
          method: ApiMethod.get,
        );
      case SignalEndpoint.getSignalType:
        return RequestOptions(
          path: "/signal/types",
          method: ApiMethod.get,
        );
      case SignalEndpoint.getSignalPair:
        return RequestOptions(
          path: "/signal/pairs",
          method: ApiMethod.get,
        );
      case SignalEndpoint.sendProviderRegister:
        return RequestOptions(
          path: "/user/signal/provider-register",
          method: ApiMethod.post,
        );
      case SignalEndpoint.sendProviderUpdateFee:
        return RequestOptions(
          path: "/user/signal/provider-fee-update/$params",
          method: ApiMethod.post,
        );
      case SignalEndpoint.sendProviderUpdateProfile:
        return RequestOptions(
          path: "/user/signal/provider-profile-update/$params",
          method: ApiMethod.post,
        );
      case SignalEndpoint.sendProviderDelete:
        return RequestOptions(
          path: "/user/signal/provider-delete/$params",
          method: ApiMethod.post,
        );
      case SignalEndpoint.getFollowedProvider:
        return RequestOptions(
          path: "/user/signal/provider-list",
          method: ApiMethod.get,
        );
      case SignalEndpoint.getSubscriberList:
        return RequestOptions(
          path: "/user/signal/$params/subscriber-list",
          method: ApiMethod.get,
        );
      case SignalEndpoint.sendExecuteSignal:
        return RequestOptions(
          path: "/user/signal/$params/execute",
          method: ApiMethod.post,
        );

      case SignalEndpoint.getExecuteTradeAccount:
        return RequestOptions(
          path: "/user/signal/$params/execute/trade-accounts",
          method: ApiMethod.get,
        );
      case SignalEndpoint.getChangeFeeNotification:
        return RequestOptions(
          path: "/user/signal/change-fee-notification/$params",
          method: ApiMethod.get,
        );
      case SignalEndpoint.getChangeFeeProvider:
        return RequestOptions(
          path: "/user/signal/detail-subscribe/$params",
          method: ApiMethod.get,
        );
      case SignalEndpoint.sendChangeFeeNotification:
        return RequestOptions(
          path: "/user/signal/change-fee-notification/$params",
          method: ApiMethod.post,
        );
      case SignalEndpoint.getProviderSignalFilter:
        return RequestOptions(
          path: "/signal/providers/filter",
          method: ApiMethod.get,
        );
    }
  }
}

abstract class ISignalProvider {
  Future<Either<String?, List<ProviderDetailEntity>>> getProviderList({
    int? page,
    int? limit,
    String? providerName,
    int? accType,
    int? accuracy,
  });

  Future<Either<String?, List<ProviderDetailEntity>>>
      getProviderListWithFilter({
    int? page,
    int? limit,
    String? providerName,
    int? accType,
    int? priceFilter,
    String? orderFilter,
  });

  Future<Either<String?, List<ProviderDetailEntity>>> getMyProviderList({
    int? page,
    int? limit,
  });

  Future<Either<String?, ProviderDetailEntity>> getProviderDetail({
    required String idProvider,
  });

  Future<Either<String?, SubscribeFeeEntity>> getSubscribeFee({
    required String idProvider,
  });

  Future<Either<String?, void>> sendSubscribeProvider({
    required String idProvider,
  });

  Future<Either<String?, void>> sendUnsubscribeProvider({
    required String idProvider,
  });

  Future<Either<String?, List<ItemEntity>>> getSignalProviderType();

  Future<Either<String?, List<ItemEntity>>> getSignalType();

  Future<Either<String?, List<SignalPairEntity>>> getSignalPair();

  Future<Either<String?, ProviderDetailEntity>> sendProviderRegister({
    required String name,
    required String description,
    required String displayImage,
    required String subscriberCharge,
    required int signalProviderTypeId,
  });

  Future<Either<String?, void>> sendProviderUpdateFee({
    required String providerId,
    required String? subscriberCharge,
    required int signalProviderTypeId,
  });

  Future<Either<String?, void>> sendProviderUpdateProfile({
    required String providerId,
    required String name,
    required String description,
    required String displayImage,
  });

  Future<Either<String?, void>> sendProviderDelete({
    required String providerId,
    required String reason,
  });

  Future<Either<String?, List<FollowedProviderEntity>>> getFollowedProvider({
    required int? page,
    required int? limit,
    required String? providerName,
  });

  Future<Either<String?, List<FollowedProviderEntity>>> getSubscriberListById({
    required int? page,
    required int? limit,
    required String? subscriberName,
    required String idProvider,
  });

  Future<Either<String?, void>> sendExecuteSignal({
    required String signalPostId,
    required int signalTypeId,
    required int signalPairId,
    required int accountNumber,
    required double openPosition,
    required double closePrice,
    required double stopLoss,
    required double volume,
  });

  Future<Either<String?, ChangeFeeNotificationEntity>>
      getChangeFeeNotification({
    required String postId,
  });

  Future<Either<String?, ChangeFeeProviderEntity>> getChangeFeeProvider({
    required String providerId,
  });

  Future<Either<String?, void>> sendChangeFeeNotification({
    required String providerId,
    required int typeId,
  });

  Future<Either<String?, ProviderSignalFilterEntity>> getProviderSignalFilter();
}

class SignalProvider implements ISignalProvider {
  final ApiClientService client;

  SignalProvider(this.client);

  @override
  Future<Either<String?, List<ProviderDetailEntity>>> getProviderList({
    int? page,
    int? limit,
    String? providerName,
    int? accType,
    int? accuracy,
  }) async {
    final queryParams = {
      'page': page,
      'limit': limit,
      'provider_name': providerName,
      'acc_type': accType,
      'accuracy': accuracy,
    };

    final res = await client.requestRecords<ProviderDetailEntity>(
      route: SignalRoute(SignalEndpoint.getProviderList),
      decodeData: (data) => ProviderDetailEntity.fromJson(data),
      queryParams: queryParams,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<ProviderDetailEntity>>>
      getProviderListWithFilter({
    int? page,
    int? limit,
    String? providerName,
    int? accType,
    int? priceFilter,
    String? orderFilter,
  }) async {
    final queryParams = {
      'page': page,
      'limit': limit,
      'provider_name': providerName,
      'acc_type': accType,
      'price_filter': priceFilter,
      'order_filter': orderFilter,
    };

    final res = await client.requestRecords<ProviderDetailEntity>(
      route: SignalRoute(SignalEndpoint.getProviderListWithFilter),
      decodeData: (data) => ProviderDetailEntity.fromJson(data),
      queryParams: queryParams,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<ProviderDetailEntity>>> getMyProviderList({
    int? page,
    int? limit,
  }) async {
    final queryParams = {
      'page': page,
      'limit': limit,
    };
    final res = await client.requestRecords<ProviderDetailEntity>(
      route: SignalRoute(SignalEndpoint.getMyProviderList),
      decodeData: (data) => ProviderDetailEntity.fromJson(data),
      queryParams: queryParams,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, ProviderDetailEntity>> getProviderDetail({
    required String idProvider,
  }) async {
    final res = await client.request<ProviderDetailEntity>(
      route: SignalRoute(
        SignalEndpoint.getProviderDetail,
        params: idProvider,
      ),
      decodeData: (data) => ProviderDetailEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, SubscribeFeeEntity>> getSubscribeFee({
    required String idProvider,
  }) async {
    final res = await client.request<SubscribeFeeEntity>(
      route: SignalRoute(SignalEndpoint.getSubscribeFee, params: idProvider),
      decodeData: (data) => SubscribeFeeEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> sendSubscribeProvider({
    required String idProvider,
  }) async {
    final data = {
      'signal_provider_id': idProvider,
    };

    final res = await client.requestIgnoreData(
      route: SignalRoute(SignalEndpoint.sendSubscribeProvider),
      data: data,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> sendUnsubscribeProvider({
    required String idProvider,
  }) async {
    final data = {
      'signal_provider_id': idProvider,
    };

    final res = await client.requestIgnoreData(
      route: SignalRoute(SignalEndpoint.sendUnsubscribeProvider),
      data: data,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<ItemEntity>>> getSignalProviderType() async {
    final res = await client.requestList<ItemEntity>(
      route: SignalRoute(SignalEndpoint.getSignalProviderType),
      decodeData: (data) => ItemEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<ItemEntity>>> getSignalType() async {
    final res = await client.requestList<ItemEntity>(
      route: SignalRoute(SignalEndpoint.getSignalType),
      decodeData: (data) => ItemEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<SignalPairEntity>>> getSignalPair() async {
    final res = await client.requestList<SignalPairEntity>(
      route: SignalRoute(SignalEndpoint.getSignalPair),
      decodeData: (data) => SignalPairEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, ProviderDetailEntity>> sendProviderRegister({
    required String name,
    required String description,
    required String displayImage,
    required String subscriberCharge,
    required int signalProviderTypeId,
  }) async {
    final displayImageCompress = displayImage.isEmpty
        ? ''
        : await Utils.multipartFileFromFilePath(
            displayImage,
            isCompressed: true,
          );
    final data = FormData.fromMap({
      "name": name,
      "description": description,
      "display_image": displayImageCompress,
      "subscriber_charge": subscriberCharge,
      "signal_provider_type_id": signalProviderTypeId,
    });
    final res = await client.request(
      route: SignalRoute(SignalEndpoint.sendProviderRegister),
      data: data,
      decodeData: (data) => ProviderDetailEntity.fromJson(data),
    );
    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> sendProviderUpdateFee({
    required String providerId,
    required String? subscriberCharge,
    required int signalProviderTypeId,
  }) async {
    final data = FormData.fromMap({
      "subscriber_charge": subscriberCharge,
      "signal_provider_type_id": signalProviderTypeId,
    });

    final res = await client.requestIgnoreData(
      route:
          SignalRoute(SignalEndpoint.sendProviderUpdateFee, params: providerId),
      data: data,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> sendProviderUpdateProfile({
    required String providerId,
    required String name,
    required String description,
    required String displayImage,
  }) async {
    final displayImageCompress = displayImage.isEmpty
        ? ''
        : await Utils.multipartFileFromFilePath(
            displayImage,
            isCompressed: true,
          );
    final data = FormData.fromMap({
      "name": name,
      "description": description,
      "display_image": displayImageCompress,
    });

    final res = await client.requestIgnoreData(
      route: SignalRoute(SignalEndpoint.sendProviderUpdateProfile,
          params: providerId),
      data: data,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> sendProviderDelete({
    required String providerId,
    required String reason,
  }) async {
    final data = FormData.fromMap({
      "reason": reason,
    });

    final res = await client.requestIgnoreData(
      route: SignalRoute(SignalEndpoint.sendProviderDelete, params: providerId),
      data: data,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<FollowedProviderEntity>>> getFollowedProvider({
    required int? page,
    required int? limit,
    required String? providerName,
  }) async {
    final queryParams = {
      'page': page,
      'limit': limit,
      'provider_name': providerName,
    };

    final res = await client.requestRecords<FollowedProviderEntity>(
      route: SignalRoute(SignalEndpoint.getFollowedProvider),
      decodeData: (data) => FollowedProviderEntity.fromJson(data),
      queryParams: queryParams,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<FollowedProviderEntity>>> getSubscriberListById({
    required int? page,
    required int? limit,
    required String? subscriberName,
    required String idProvider,
  }) async {
    final queryParams = {
      'page': page,
      'limit': limit,
      'subscriber_name': subscriberName,
    };

    final res = await client.requestRecords<FollowedProviderEntity>(
      route: SignalRoute(SignalEndpoint.getSubscriberList, params: idProvider),
      decodeData: (data) => FollowedProviderEntity.fromJson(data),
      queryParams: queryParams,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> sendExecuteSignal({
    required String signalPostId,
    required int signalTypeId,
    required int signalPairId,
    required int accountNumber,
    required double openPosition,
    required double closePrice,
    required double stopLoss,
    required double volume,
  }) async {
    final data = FormData.fromMap({
      "signal_type_id": signalTypeId,
      "signal_pair_id": signalPairId,
      "account_number": accountNumber,
      "open_position": openPosition,
      "close_price": closePrice,
      "stop_loss": stopLoss,
      "volume": volume,
    });

    final res = await client.requestIgnoreData(
      route:
          SignalRoute(SignalEndpoint.sendExecuteSignal, params: signalPostId),
      data: data,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, ChangeFeeNotificationEntity>>
      getChangeFeeNotification({
    required String postId,
  }) async {
    final res = await client.request<ChangeFeeNotificationEntity>(
      route:
          SignalRoute(SignalEndpoint.getChangeFeeNotification, params: postId),
      decodeData: (data) => ChangeFeeNotificationEntity.fromJson(data),
    );
    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, ChangeFeeProviderEntity>> getChangeFeeProvider({
    required String providerId,
  }) async {
    final res = await client.request<ChangeFeeProviderEntity>(
      route:
          SignalRoute(SignalEndpoint.getChangeFeeProvider, params: providerId),
      decodeData: (data) => ChangeFeeProviderEntity.fromJson(data),
    );
    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> sendChangeFeeNotification({
    required String providerId,
    required int typeId,
  }) async {
    final formData = {
      'type': typeId,
    };

    final res = await client.requestIgnoreData(
      route: SignalRoute(
        SignalEndpoint.sendChangeFeeNotification,
        params: providerId,
      ),
      data: formData,
    );
    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, ProviderSignalFilterEntity>>
      getProviderSignalFilter() async {
    final res = await client.request(
      route: SignalRoute(SignalEndpoint.getProviderSignalFilter),
      decodeData: (data) => ProviderSignalFilterEntity.fromJson(data),
    );
    return res.leftMap((l) => l?.message);
  }
}
