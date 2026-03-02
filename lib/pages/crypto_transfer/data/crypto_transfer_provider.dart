import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/common/entity/request_otp_entity.dart';
import 'package:gic_mobile/pages/crypto_transfer/domain/entity/address_entity.dart';
import 'package:gic_mobile/pages/crypto_transfer/domain/entity/crypto_address_entity.dart';
import 'package:gic_mobile/pages/crypto_transfer/domain/entity/crypto_iso_entity.dart';
import 'package:gic_mobile/pages/crypto_transfer/domain/entity/crypto_recipient_address_entity.dart';
import 'package:gic_mobile/services/api_client_service.dart';
import 'package:gic_mobile/shared/api/api_response.dart';
import 'package:gic_mobile/shared/api/api_route.dart';

enum CryptoTransferEndpoint {
  getAddressGict, // OLD API
  sendTransfer, // OLD API
  transferWgict, // OLD API
  sendWdOtpEmail,
  sendWdOtpPhone,
  sendWd,
  getIsoCurrencies,
  getCryptoNetwork,
  getAddressList,
  addAddress,
  getDetailAddress,
  updateAddress,
  deleteAddress,
  getAddress,
  sendGenerateAddress,
}

class CryptoTransferRoute implements ApiRouteConfigurable {
  final CryptoTransferEndpoint endpoint;

  final String? params;

  CryptoTransferRoute(this.endpoint, {this.params});

  @override
  RequestOptions getConfig() {
    switch (endpoint) {
      case CryptoTransferEndpoint.getAddressGict:
        return RequestOptions(
          path: '/user/wallet/crypto-transfer/get-address',
          method: ApiMethod.get,
        );
      case CryptoTransferEndpoint.sendTransfer: // OLD API
        return RequestOptions(
          path: '/user/wallet/crypto-transfer/send',
          method: ApiMethod.post,
        );
      case CryptoTransferEndpoint.transferWgict: // OLD API
        return RequestOptions(
          path: '/user/wallet/crypto-transfer/send-wgict',
          method: ApiMethod.post,
        );
      case CryptoTransferEndpoint.sendWdOtpEmail:
        return RequestOptions(
          path: '/user/wallet/withdraw/crypto/email-otp',
          method: ApiMethod.post,
        );
      case CryptoTransferEndpoint.sendWdOtpPhone:
        return RequestOptions(
          path: '/user/wallet/withdraw/crypto/sms-otp',
          method: ApiMethod.post,
        );
      case CryptoTransferEndpoint.sendWd:
        return RequestOptions(
          path: '/user/wallet/withdraw/crypto/v2',
          method: ApiMethod.post,
        );
      case CryptoTransferEndpoint.getIsoCurrencies:
        return RequestOptions(
          path: '/user/wallet/iso-currencies',
          method: ApiMethod.get,
        );
      case CryptoTransferEndpoint.getCryptoNetwork:
        return RequestOptions(
          path: '/user/wallet/withdraw/crypto/network',
          method: ApiMethod.get,
        );
      case CryptoTransferEndpoint.getAddressList:
        return RequestOptions(
          path: '/user/wallet/recipient',
          method: ApiMethod.get,
        );
      case CryptoTransferEndpoint.addAddress:
        return RequestOptions(
          path: '/user/wallet/recipient/add',
          method: ApiMethod.post,
        );
      case CryptoTransferEndpoint.getDetailAddress:
        return RequestOptions(
          path: '/user/wallet/recipient/$params',
          method: ApiMethod.get,
        );
      case CryptoTransferEndpoint.updateAddress:
        return RequestOptions(
          path: '/user/wallet/recipient/$params/update',
          method: ApiMethod.post,
        );
      case CryptoTransferEndpoint.deleteAddress:
        return RequestOptions(
          path: '/user/wallet/recipient/$params/delete',
          method: ApiMethod.post,
        );
      case CryptoTransferEndpoint.getAddress:
        return RequestOptions(
          path: '/user/wallet/crypto-transfer/address',
          method: ApiMethod.get,
        );
      case CryptoTransferEndpoint.sendGenerateAddress:
        return RequestOptions(
          path: '/user/wallet/crypto-transfer/generate-address',
          method: ApiMethod.post,
        );
    }
  }
}

abstract class ICryptoTransferProvider {
  @Deprecated('Use getAddress() instead')
  Future<Either<String?, AddressEntity>> getAddressGict();

  @Deprecated('Use wd() instead')
  Future<Either<String?, void>> transfer({
    required num amount,
    required String address,
  });

  @Deprecated('Use wd() instead')
  Future<Either<String?, void>> transferWgict({
    required num amount,
    required String address,
  });

  Future<Either<String?, RequestOtpEntity>> sendWdOtpEmail({
    required double amount,
    required String address,
    required String iso,
  });

  Future<Either<String?, RequestOtpEntity>> sendWdOtpPhone({
    required double amount,
    required String address,
    required String iso,
    required int type,
  });

  Future<Either<ErrorResponse?, void>> wd({
    required String iso,
    required String smsOtp,
    required String emailOtp,
    required String address,
    required double amount,
    required bool isSave,
    required String label,
    required int network,
  });

  Future<Either<String?, List<CryptoIsoEntity>>> getIsoCurrencies({
    bool isCrypto = false,
  });

  Future<Either<String?, List<ItemEntity>>> getCryptoNetwork({
    required int type,
  });

  Future<Either<String?, List<CryptoRecipientAddressEntity>>> getAddressList({
    required int? type,
  });

  Future<Either<ErrorResponse?, void>> addAddress({
    required int type,
    required String label,
    required String address,
    required int network,
    String? pin,
  });

  Future<Either<String?, CryptoRecipientAddressEntity>> detailAddress({
    required int id,
  });

  Future<Either<ErrorResponse?, void>> updateAddress({
    required int id,
    required int type,
    required String label,
    required String address,
    required int network,
    String? pin,
  });

  Future<Either<ErrorResponse?, void>> deleteAddressList({
    required int id,
    String? pin,
  });

  Future<Either<String?, CryptoAddressEntity>> getAddress({
    required int id,
  });

  Future<Either<String?, AddressEntity>> generateAddress({
    required int id,
  });
}

class CryptoTransferProvider implements ICryptoTransferProvider {
  final ApiClientService client;

  CryptoTransferProvider(this.client);

  @Deprecated('Use getAddress(id) instead')
  @override
  Future<Either<String?, AddressEntity>> getAddressGict() async {
    final res = await client.request<AddressEntity>(
      route: CryptoTransferRoute(CryptoTransferEndpoint.getAddressGict),
      decodeData: (data) => AddressEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @Deprecated('Use wd() instead')
  @override
  Future<Either<String?, void>> transfer({
    required num amount,
    required String address,
  }) async {
    final form = {
      "amount": amount,
      "address": address,
    };

    final res = await client.requestIgnoreData(
      route: CryptoTransferRoute(CryptoTransferEndpoint.sendTransfer),
      data: form,
    );

    return res.leftMap((l) => l?.message);
  }

  @Deprecated('Use wd() instead')
  @override
  Future<Either<String?, void>> transferWgict({
    required num amount,
    required String address,
  }) async {
    final form = {
      "amount": amount,
      "to_address": address,
    };

    final res = await client.requestIgnoreData(
      route: CryptoTransferRoute(CryptoTransferEndpoint.transferWgict),
      data: form,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, RequestOtpEntity>> sendWdOtpEmail({
    required double amount,
    required String address,
    required String iso,
  }) async {
    final form = {
      "amount": amount,
      "address": address,
      "iso": iso,
    };

    final res = await client.request<RequestOtpEntity>(
      route: CryptoTransferRoute(CryptoTransferEndpoint.sendWdOtpEmail),
      data: form,
      decodeData: (data) => RequestOtpEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, RequestOtpEntity>> sendWdOtpPhone({
    required double amount,
    required String address,
    required String iso,
    required int type,
  }) async {
    final form = {
      "amount": amount,
      "address": address,
      "iso": iso,
      "type": type,
    };

    final res = await client.request<RequestOtpEntity>(
      route: CryptoTransferRoute(CryptoTransferEndpoint.sendWdOtpPhone),
      data: form,
      decodeData: (data) => RequestOtpEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<ErrorResponse?, void>> wd({
    required String iso,
    required String smsOtp,
    required String emailOtp,
    required String address,
    required double amount,
    required bool isSave,
    required String label,
    required int network,
  }) async {
    final form = {
      "iso": iso,
      "sms_otp": smsOtp,
      "email_otp": emailOtp,
      "address": address,
      "amount": amount,
      "is_save": isSave,
      "label": label,
      "network": network,
    };

    final res = await client.requestIgnoreData(
      route: CryptoTransferRoute(CryptoTransferEndpoint.sendWd),
      data: form,
    );

    return res;
  }

  @override
  Future<Either<String?, List<CryptoIsoEntity>>> getIsoCurrencies({
    bool isCrypto = false,
  }) async {
    final query = {
      'is_crypto_only': isCrypto,
    };

    final res = await client.requestList<CryptoIsoEntity>(
      route: CryptoTransferRoute(CryptoTransferEndpoint.getIsoCurrencies),
      decodeData: (data) => CryptoIsoEntity.fromJson(data),
      queryParams: query,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<ItemEntity>>> getCryptoNetwork({
    required int type,
  }) async {
    final query = {
      "type": type,
    };

    final res = await client.requestList<ItemEntity>(
      route: CryptoTransferRoute(CryptoTransferEndpoint.getCryptoNetwork),
      decodeData: (data) => ItemEntity.fromJson(data),
      queryParams: query,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, List<CryptoRecipientAddressEntity>>> getAddressList({
    required int? type,
  }) async {
    final query = {
      "type": type,
    };

    final res = await client.requestList<CryptoRecipientAddressEntity>(
      route: CryptoTransferRoute(CryptoTransferEndpoint.getAddressList),
      decodeData: (data) => CryptoRecipientAddressEntity.fromJson(data),
      queryParams: query,
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<ErrorResponse?, void>> addAddress({
    required int type,
    required String label,
    required String address,
    required int network,
    String? pin,
  }) async {
    final data = {
      "type": type,
      "label": label,
      "address": address,
      "network": network,
      "pin": pin,
    };

    final res = await client.requestIgnoreData(
      route: CryptoTransferRoute(CryptoTransferEndpoint.addAddress),
      data: data,
    );

    return res;
  }

  @override
  Future<Either<String?, CryptoRecipientAddressEntity>> detailAddress({
    required int id,
  }) async {
    final res = await client.request<CryptoRecipientAddressEntity>(
      route: CryptoTransferRoute(
        CryptoTransferEndpoint.getDetailAddress,
        params: id.toString(),
      ),
      decodeData: (data) => CryptoRecipientAddressEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<ErrorResponse?, void>> updateAddress({
    required int id,
    required int type,
    required String label,
    required String address,
    required int network,
    String? pin,
  }) async {
    final data = {
      "id": id,
      "type": type,
      "label": label,
      "address": address,
      "network": network,
      "pin": pin,
    };

    final res = await client.requestIgnoreData(
      route: CryptoTransferRoute(
        CryptoTransferEndpoint.updateAddress,
        params: id.toString(),
      ),
      data: data,
    );

    return res;
  }

  @override
  Future<Either<ErrorResponse?, void>> deleteAddressList({
    required int id,
    String? pin,
  }) async {
    final data = {
      "pin": pin,
    };

    final res = await client.requestIgnoreData(
      route: CryptoTransferRoute(
        CryptoTransferEndpoint.deleteAddress,
        params: id.toString(),
      ),
      data: data,
    );

    return res;
  }

  @override
  Future<Either<String?, CryptoAddressEntity>> getAddress({
    required int id,
  }) async {
    final query = {
      "iso_id": id,
    };

    final res = await client.request<CryptoAddressEntity>(
      route: CryptoTransferRoute(CryptoTransferEndpoint.getAddress),
      queryParams: query,
      decodeData: (data) => CryptoAddressEntity.fromJson(data),
    );

    return res.leftMap((l) => l?.message);
  }

  @override
  Future<Either<String?, AddressEntity>> generateAddress({
    required int id,
  }) async {
    final data = {
      "iso_id": id,
    };

    final res = await client.request<AddressEntity>(
      route: CryptoTransferRoute(CryptoTransferEndpoint.sendGenerateAddress),
      decodeData: (data) => AddressEntity.fromJson(data),
      data: data,
    );

    return res.leftMap((l) => l?.message);
  }
}
