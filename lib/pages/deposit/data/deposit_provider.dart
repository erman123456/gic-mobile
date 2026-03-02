import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/deposit/domain/entity/amount_recommendation_entity.dart';
import 'package:gic_mobile/pages/deposit/domain/entity/auto_bca_entity.dart';
import 'package:gic_mobile/pages/deposit/domain/entity/bank_data_entity.dart';
import 'package:gic_mobile/pages/deposit/domain/entity/duitku_request_entity.dart';
import 'package:gic_mobile/pages/deposit/domain/entity/list_options_entity.dart';
import 'package:gic_mobile/pages/deposit/domain/entity/manual_deposit_entity.dart';
import 'package:gic_mobile/pages/deposit/domain/entity/payment_method_entity.dart';
import 'package:gic_mobile/pages/deposit/domain/entity/amount_converter_entity.dart';
import 'package:gic_mobile/pages/deposit/domain/entity/send_deposit_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_response.dart';
import 'package:gic_mobile/shared/api/api_route.dart';
import 'package:gic_mobile/shared/utils.dart';

enum DepositEndpoint {
  getAutoBca,
  sendManualDeposit,
  getListOptions,
  getDuitkuPaymentMethod,
  sendDuitku,
  getAmountRecommendation,
  getAmountConverter,
  sendDeposit,
  getBankData
}

class DepositRoute implements ApiRouteConfigurable {
  final DepositEndpoint endpoint;

  DepositRoute(this.endpoint);

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case DepositEndpoint.getAutoBca:
        return RequestOptions(
          path: '/user/wallet/deposit/auto-bca',
          method: ApiMethod.get,
        );
      case DepositEndpoint.sendManualDeposit:
        return RequestOptions(
          path: '/user/wallet/deposit/manual-deposit',
          method: ApiMethod.post,
        );
      case DepositEndpoint.getListOptions:
        return RequestOptions(
          path: '/user/wallet/deposit/payment-methods',
          method: ApiMethod.get,
        );
      case DepositEndpoint.getDuitkuPaymentMethod:
        return RequestOptions(
          path: '/user/wallet/deposit/duitku/payment-methods',
          method: ApiMethod.get,
        );
      case DepositEndpoint.sendDuitku:
        return RequestOptions(
          path: '/user/wallet/deposit',
          method: ApiMethod.post,
        );
      case DepositEndpoint.getAmountRecommendation:
        return RequestOptions(
          path: '/user/wallet/deposit/recommended-amounts',
          method: ApiMethod.get,
        );
      case DepositEndpoint.getAmountConverter:
        return RequestOptions(
          path: '/user/wallet/deposit/amount-converter',
          method: ApiMethod.get,
        );
      case DepositEndpoint.sendDeposit:
        return RequestOptions(
          path: '/user/wallet/deposit',
          method: ApiMethod.post,
        );
      case DepositEndpoint.getBankData:
        return RequestOptions(
          path: '/user/wallet/deposit/bank-data',
          method: ApiMethod.get,
        );
    }
  }
}

abstract class IDepositProvider {
  Future<Either<String?, AutoBcaEntity>> getAutoDepositBca();

  Future<Either<String?, void>> sendManualDeposit(ManualDepositEntity data);

  Future<Either<String?, ListOptionsEntity>> getListOptions();

  Future<Either<String?, List<PaymentMethodEntity>>> getPaymentMethod();

  Future<Either<ErrorResponse?, DuitkuRequestEntity>> duitku({
    required String method,
    required num amount,
    String? phoneNumber,
  });

  Future<Either<String?, AmountRecommendationEntity>> getAmountRecommendation();

  Future<Either<String?, AmountConverterEntity>> getAmountConverter({
    required num amount,
    required String iso,
  });

  Future<Either<ErrorResponse?, DuitkuRequestEntity>> sendDeposit(
      SendDepositEntity data);

  Future<Either<String?, List<BankDataEntity>>> getBankData();
}

class DepositProvider implements IDepositProvider {
  final ApiClientService client;

  DepositProvider(this.client);

  @override
  Future<Either<String?, AutoBcaEntity>> getAutoDepositBca() async {
    final res = await client.request<AutoBcaEntity>(
      route: DepositRoute(DepositEndpoint.getAutoBca),
      decodeData: (data) => AutoBcaEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, void>> sendManualDeposit(
    ManualDepositEntity data,
  ) async {
    final formData = FormData.fromMap({
      'transfer_photo':
          await Utils.multipartFileFromFilePath(data.transferPhotoUri),
      'bank_id': data.bankId,
      'account_name': data.accountName,
      'account_number': data.accountNumber,
      'amount': data.amount,
    });

    final res = await client.requestIgnoreData(
      route: DepositRoute(DepositEndpoint.sendManualDeposit),
      data: formData,
      contentType: Headers.formUrlEncodedContentType,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, ListOptionsEntity>> getListOptions() async {
    final res = await client.request<ListOptionsEntity>(
      route: DepositRoute(DepositEndpoint.getListOptions),
      decodeData: (data) => ListOptionsEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<PaymentMethodEntity>>> getPaymentMethod() async {
    final res = await client.requestList<PaymentMethodEntity>(
      route: DepositRoute(DepositEndpoint.getDuitkuPaymentMethod),
      decodeData: (data) => PaymentMethodEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<ErrorResponse?, DuitkuRequestEntity>> duitku({
    required String method,
    required num amount,
    String? phoneNumber,
  }) async {
    final formData = {
      'payment_method': method,
      'amount': amount,
      'phone_number': phoneNumber,
    };

    final res = await client.request<DuitkuRequestEntity>(
      route: DepositRoute(DepositEndpoint.sendDuitku),
      decodeData: (data) => DuitkuRequestEntity.fromJson(data),
      data: formData,
    );

    return res;
  }

  @override
  Future<Either<String?, AmountRecommendationEntity>>
      getAmountRecommendation() async {
    final res = await client.request<AmountRecommendationEntity>(
      route: DepositRoute(DepositEndpoint.getAmountRecommendation),
      decodeData: (data) => AmountRecommendationEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, AmountConverterEntity>> getAmountConverter({
    required num amount,
    required String iso,
  }) async {
    final param = {
      'amount': amount,
      'iso': iso,
    };
    final res = await client.request<AmountConverterEntity>(
      route: DepositRoute(DepositEndpoint.getAmountConverter),
      queryParams: param,
      decodeData: (data) => AmountConverterEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<ErrorResponse?, DuitkuRequestEntity>> sendDeposit(
    SendDepositEntity data,
  ) async {
    final formData = FormData.fromMap(data.toJson());
    final res = await client.request(
      route: DepositRoute(DepositEndpoint.sendDeposit),
      data: formData,
      contentType: Headers.formUrlEncodedContentType,
      decodeData: (data) => DuitkuRequestEntity.fromJson(data),
    );

    return res;
  }

  @override
  Future<Either<String?, List<BankDataEntity>>> getBankData() async {
    final res = await client.requestList<BankDataEntity>(
      route: DepositRoute(DepositEndpoint.getBankData),
      decodeData: (data) => BankDataEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }
}
