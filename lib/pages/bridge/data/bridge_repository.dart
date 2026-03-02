import 'package:dartz/dartz.dart';
import 'package:gic_mobile/pages/bridge/data/bridge_provider.dart';
import 'package:gic_mobile/pages/bridge/domain/entity/bridge_currency_info_entity.dart';
import 'package:gic_mobile/pages/bridge/domain/entity/bridge_member_info_entity.dart';
import 'package:gic_mobile/pages/common/entity/faq_list_entity.dart';
import 'package:gic_mobile/pages/common/entity/info_guide_entity.dart';
import 'package:gic_mobile/pages/common/provider/faq_provider.dart';
import 'package:gic_mobile/pages/common/provider/info_guide_provider.dart';

abstract class IBridgeRepository {
  Future<Either<String?, BridgeMemberInfoEntity>> getMemberInfo();

  Future<Either<String?, List<FaqListEntity>>> getFaq({
    required String slugName,
  });

  Future<Either<String?, List<BridgeCurrencyInfoEntity>>> getCurrencyInfo();

  Future<Either<String?, void>> sendBurnGict({
    required num amount,
  });

  Future<Either<String?, void>> addGict({
    required num amount,
    required String email,
    required int memberId,
  });

  Future<Either<String?, void>> convert({
    required String fromType,
    required String toType,
    required num amount,
  });

  Future<Either<String?, InfoGuideEntity>> getInfoBridge();
}

class BridgeRepository implements IBridgeRepository {
  final IBridgeProvider bridgeProvider;
  final IInfoGuideProvider infoGuideProvider;
  final IFAQProvider faq;

  BridgeRepository(
    this.bridgeProvider,
    this.infoGuideProvider,
    this.faq,
  );

  @override
  Future<Either<String?, BridgeMemberInfoEntity>> getMemberInfo() {
    return bridgeProvider.getMemberInfo();
  }

  @override
  Future<Either<String?, List<BridgeCurrencyInfoEntity>>> getCurrencyInfo() {
    return bridgeProvider.getCurrencyInfo();
  }

  @override
  Future<Either<String?, void>> sendBurnGict({
    required num amount,
  }) async {
    return bridgeProvider.sendBurnGict(amount: amount);
  }

  @override
  Future<Either<String?, void>> addGict({
    required num amount,
    required String email,
    required int memberId,
  }) {
    return bridgeProvider.addGict(
      amount: amount,
      email: email,
      memberId: memberId,
    );
  }

  @override
  Future<Either<String?, void>> convert({
    required num amount,
    required String fromType,
    required String toType,
  }) async {
    return bridgeProvider.sendConvert(
        fromType: fromType, toType: toType, amount: amount);
  }

  @override
  Future<Either<String?, InfoGuideEntity>> getInfoBridge() {
    return infoGuideProvider.getGuideInfo(slugName: 'bridge');
  }

  @override
  Future<Either<String?, List<FaqListEntity>>> getFaq({
    required String slugName,
  }) {
    return faq.getFaq(slugName: slugName);
  }
}
