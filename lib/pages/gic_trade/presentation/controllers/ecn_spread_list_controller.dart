import 'package:dartz/dartz.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/gic_trade/data/gic_trade_repository.dart';
import 'package:gic_mobile/pages/gic_trade/domain/entity/ecn_spread_entity.dart';
import 'package:gic_mobile/routes/route_group/gic_trade_routes.dart';
import 'package:gic_mobile/shared/hdt_controller_helper.dart';

class EcnSpreadListController extends GetxController {
  final HdtControllerHelper<EcnSpreadEntity> hdtControllerHelper;

  final IGicTradeRepository repo;

  EcnSpreadListController(this.repo)
      : hdtControllerHelper =
            HdtControllerHelper<EcnSpreadEntity>(loadList: (page) async {
          final idParentType = GicTradeRoutes.getIdParentType();
          final idChildType = GicTradeRoutes.getIdChildType();

          if (idParentType == -1 || idChildType == -1) {
            Get.back();
            return const Left(null);
          }

          return repo.getEcnSpread(
            page: page,
            limit: 20,
            idParentType: idParentType,
            idChildType: idChildType,
          );
        });
}
