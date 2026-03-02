import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/common/provider/info_guide_provider.dart';
import 'package:gic_mobile/pages/crypto_transfer/data/crypto_transfer_provider.dart';
import 'package:gic_mobile/pages/crypto_transfer/domain/entity/crypto_iso_entity.dart';
import 'package:gic_mobile/pages/crypto_transfer/domain/entity/crypto_recipient_address_entity.dart';
import 'package:gic_mobile/shared/api/api_response.dart';

abstract class IManageAddressRepository {
  Future<Either<String?, List<CryptoIsoEntity>>> getIsoCurrencies({
    bool isCrypto = false,
  });

  Future<Either<String?, List<CryptoRecipientAddressEntity>>> getAddressList({
    int? type,
  });

  Future<Either<String?, List<ItemEntity>>> getCryptoNetwork({
    required int type,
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
}

class ManageAddressRepository implements IManageAddressRepository {
  final ICryptoTransferProvider cryptoTransferProvider;
  final IInfoGuideProvider infoGuideProvider;

  ManageAddressRepository(
    this.cryptoTransferProvider,
    this.infoGuideProvider,
  );

  @override
  Future<Either<String?, List<CryptoIsoEntity>>> getIsoCurrencies({
    bool isCrypto = false,
  }) {
    return cryptoTransferProvider.getIsoCurrencies(isCrypto: isCrypto);
  }

  @override
  Future<Either<String?, List<CryptoRecipientAddressEntity>>> getAddressList({
    int? type,
  }) async {
    return cryptoTransferProvider.getAddressList(type: type);
  }

  @override
  Future<Either<String?, List<ItemEntity>>> getCryptoNetwork({
    required int type,
  }) {
    return cryptoTransferProvider.getCryptoNetwork(type: type);
  }

  @override
  Future<Either<ErrorResponse?, void>> addAddress({
    required int type,
    required String label,
    required String address,
    required int network,
    String? pin,
  }) {
    return cryptoTransferProvider.addAddress(
      type: type,
      label: label,
      address: address,
      network: network,
      pin: pin,
    );
  }

  @override
  Future<Either<ErrorResponse?, void>> deleteAddressList({
    required int id,
    String? pin,
  }) async {
    return cryptoTransferProvider.deleteAddressList(id: id, pin: pin);
  }

  @override
  Future<Either<String?, CryptoRecipientAddressEntity>> detailAddress({
    required int id,
  }) {
    return cryptoTransferProvider.detailAddress(id: id);
  }

  @override
  Future<Either<ErrorResponse?, void>> updateAddress({
    required int id,
    required int type,
    required String label,
    required String address,
    required int network,
    String? pin,
  }) {
    return cryptoTransferProvider.updateAddress(
      id: id,
      type: type,
      label: label,
      address: address,
      network: network,
      pin: pin,
    );
  }
}
