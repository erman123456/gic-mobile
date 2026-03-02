import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/common/entity/request_otp_entity.dart';
import 'package:gic_mobile/pages/withdraw/domain/entity/withdraw_request_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_response.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum WithdrawEndpoint {
  sendRequest,
  sendWdOtpEmail,
  sendWdOtpPhone,
  sendWd,
}

class WithdrawRoute implements ApiRouteConfigurable {
  final WithdrawEndpoint endpoint;

  WithdrawRoute(this.endpoint);

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case WithdrawEndpoint.sendRequest: // OLD API
        return RequestOptions(
          path: '/user/wallet/withdraw',
          method: ApiMethod.post,
        );
      case WithdrawEndpoint.sendWdOtpEmail:
        return RequestOptions(
          path: '/user/wallet/withdraw/idr/email-otp',
          method: ApiMethod.post,
        );
      case WithdrawEndpoint.sendWdOtpPhone:
        return RequestOptions(
          path: '/user/wallet/withdraw/idr/sms-otp',
          method: ApiMethod.post,
        );
      case WithdrawEndpoint.sendWd:
        return RequestOptions(
          path: '/user/wallet/withdraw/idr',
          method: ApiMethod.post,
        );
    }
  }
}

abstract class IWithdrawProvider {
  Future<Either<ErrorResponse?, void>> sendRequest(WithdrawRequestEntity data);

  Future<Either<String?, RequestOtpEntity>> sendWdOtpEmail({
    required String bankName,
    required String bankBranch,
    required String bankAccountName,
    required String bankAccountNumber,
    required double amount,
  });

  Future<Either<String?, RequestOtpEntity>> sendWdOtpPhone({
    required String bankName,
    required String bankBranch,
    required String bankAccountName,
    required String bankAccountNumber,
    required double amount,
    required int type,
  });

  Future<Either<ErrorResponse?, void>> sendWd({
    required String bankName,
    required String bankBranch,
    required String bankAccountName,
    required String bankAccountNumber,
    required double amount,
    required String smsOtp,
    required String emailOtp,
  });
}

class WithdrawProvider implements IWithdrawProvider {
  final ApiClientService client;

  WithdrawProvider(this.client);

  @override
  Future<Either<ErrorResponse?, void>> sendRequest(
    WithdrawRequestEntity data,
  ) async {
    final res = await client.requestIgnoreData<WithdrawRequestEntity>(
      route: WithdrawRoute(WithdrawEndpoint.sendRequest),
      data: data,
    );

    return res;
  }

  @override
  Future<Either<String?, RequestOtpEntity>> sendWdOtpEmail({
    required String bankName,
    required String bankBranch,
    required String bankAccountName,
    required String bankAccountNumber,
    required double amount,
  }) async {
    final form = {
      'bank_name': bankName,
      'bank_branch': bankBranch,
      'bank_account_name': bankAccountName,
      'bank_account_number': bankAccountNumber,
      'amount': amount,
    };

    final res = await client.request<RequestOtpEntity>(
      route: WithdrawRoute(WithdrawEndpoint.sendWdOtpEmail),
      data: form,
      decodeData: (data) => RequestOtpEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, RequestOtpEntity>> sendWdOtpPhone({
    required String bankName,
    required String bankBranch,
    required String bankAccountName,
    required String bankAccountNumber,
    required double amount,
    required int type,
  }) async {
    final form = {
      'bank_name': bankName,
      'bank_branch': bankBranch,
      'bank_account_name': bankAccountName,
      'bank_account_number': bankAccountNumber,
      'amount': amount,
      "type": type,
    };

    final res = await client.request<RequestOtpEntity>(
      route: WithdrawRoute(WithdrawEndpoint.sendWdOtpPhone),
      data: form,
      decodeData: (data) => RequestOtpEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<ErrorResponse?, void>> sendWd({
    required String bankName,
    required String bankBranch,
    required String bankAccountName,
    required String bankAccountNumber,
    required double amount,
    required String smsOtp,
    required String emailOtp,
  }) async {
    final form = {
      'bank_name': bankName,
      'bank_branch': bankBranch,
      'bank_account_name': bankAccountName,
      'bank_account_number': bankAccountNumber,
      'amount': amount,
      "sms_otp": smsOtp,
      "email_otp": emailOtp,
    };

    final res = await client.requestIgnoreData(
      route: WithdrawRoute(WithdrawEndpoint.sendWd),
      data: form,
    );

    return res;
  }
}
