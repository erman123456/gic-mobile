import 'package:get/get.dart';
import 'package:gic_mobile/pages/social_trade/bindings/delete_master_binding.dart';
import 'package:gic_mobile/pages/social_trade/bindings/follow_master_binding.dart';
import 'package:gic_mobile/pages/social_trade/bindings/follow_update_binding.dart';
import 'package:gic_mobile/pages/social_trade/bindings/follower_list_binding.dart';
import 'package:gic_mobile/pages/social_trade/bindings/following_list_binding.dart';
import 'package:gic_mobile/pages/social_trade/bindings/form_master_binding.dart';
import 'package:gic_mobile/pages/social_trade/bindings/history_following_list_binding.dart';
import 'package:gic_mobile/pages/social_trade/bindings/manage_master_binding.dart';
import 'package:gic_mobile/pages/social_trade/bindings/master_detail_binding.dart';
import 'package:gic_mobile/pages/social_trade/bindings/master_update_fee_binding.dart';
import 'package:gic_mobile/pages/social_trade/bindings/master_update_info_binding.dart';
import 'package:gic_mobile/pages/social_trade/bindings/response_update_fee_binding.dart';
import 'package:gic_mobile/pages/social_trade/bindings/social_trade_binding.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/follow_master/follow_master_view.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/follower_list/follower_list_view.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/following_list/follow_detail_view.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/following_list/follow_update_view.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/following_list/following_list_view.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/following_list/history_follow_view.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/manage_master/form_delete_master_view.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/manage_master/form_master.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/manage_master/manage_master_view.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/manage_master/update_fee_view.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/manage_master/update_info_view.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/master_detail/master_detail_view.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/response_update_fee/response_update_fee.dart';
import 'package:gic_mobile/pages/social_trade/presentation/views/social_trade_view.dart';

class SocialTradeRoutes {
  const SocialTradeRoutes._();

  static String id = 'id';

  static String? getIdMaster() => Get.arguments?[id];

  static const main = "/social-trade";

  static const _manageMaster = "/manage-master";
  static const _createMaster = "/create-master";
  static const _deleteMaster = "/delete-master";

  static const _masterDetail = "/detail";
  static const _masterUpdateInfo = "/update-info";
  static const _masterUpdateFee = "/update-fee";

  // ini di-update langsung dari notifikasi
  static const _responseUpdateFee = '/response-update-fee';

  static const _followMaster = "/follow";

  static const _followingList = "/following-list";

  static const _historyFollowingList = "/history-following-list";

  static const _updateMethod = "/update";

  static const _followerList = "/follower-list";
  static const _followingDetail = "/follower-detail";

  static String manageMaster() => "$main$_manageMaster";

  static String createMaster() => "$main$_manageMaster$_createMaster";

  static String detailMaster(String id) => "$main$_masterDetail/$id";

  static String followMaster(String id) => "$main$_followMaster/$id";

  static String followingList() => main + _followingList;

  static String followingDetail() =>
      "$main$_followingList$_followingDetail";

  static String historyFollowingList() => main + _historyFollowingList;

  static Future<void> updateFollowMethod(String id, String masterId) async {
    await Get.toNamed(
      main + _followingList + _updateMethod,
      arguments: {
        'id': id,
        'masterId': masterId,
      },
    );
  }

  static String followerList() => main + _followerList;

  static Future<void> goToDeleteMaster(String idMaster) async {
    await Get.toNamed(
      main + _manageMaster + _deleteMaster,
      arguments: {
        id: idMaster,
      },
    );
  }

  static Future<void> goToListFollower({String? idMaster}) async {
    await Get.toNamed(
      main + _followerList,
      arguments: {
        id: idMaster,
      },
    );
  }

  static Future<void> goToUpdateInfoMaster(String idMaster) async {
    await Get.toNamed(
      main + _masterUpdateInfo,
      arguments: {
        id: idMaster,
      },
    );
  }

  static Future<void> goToMasterUpdateFee(String idMaster) async {
    await Get.toNamed(
      main + _masterUpdateFee,
      arguments: {
        id: idMaster,
      },
    );
  }

  // static Future<void> goToResponseUpdateFee(String idResponse) async {
  //   await Get.toNamed(
  //     _socialTrade + _responseUpdateFee,
  //     arguments: {id: idResponse},
  //   );
  // }

  static GetPage getPage() {
    return GetPage(
      name: main,
      page: () => const SocialTradeView(),
      binding: SocialTradeBinding(),
      children: [
        GetPage(
          name: "$_masterDetail/:id",
          page: () => const MasterDetailView(),
          binding: MasterDetailBinding(),
        ),
        GetPage(
          name: _masterUpdateInfo,
          page: () => const EditMaster(),
          binding: MasterUpdateInfoBinding(),
        ),
        GetPage(
          name: "$_followMaster/:id",
          page: () => const FollowMasterView(),
          binding: FollowMasterBinding(),
        ),
        GetPage(
          name: _masterUpdateFee,
          page: () => const UpdateFeeView(),
          binding: MasterUpdateFeeBinding(),
        ),
        GetPage(
          name: _followingList,
          page: () => const FollowingListView(),
          binding: FollowingListBinding(),
          children: [
            GetPage(
              name: _updateMethod,
              page: () => const FollowUpdateView(),
              binding: FollowUpdateBinding(),
            ),
            GetPage(
              name: _followingDetail,
              page: () => const FollowDetailView(),
              // binding: FollowUpdateBinding(),
            ),
          ],
        ),
        GetPage(
          name: _historyFollowingList,
          page: () => const HistoryFollowView(),
          binding: HistoryFollowingListBinding(),
          // children: [
          //   GetPage(
          //     name: _historyFollowingDetail,
          //     page: () => const FollowDetailView(),
          //   ),
          // ],
        ),
        GetPage(
          name: _followerList,
          page: () => const FollowerListView(),
          binding: FollowerListBinding(),
        ),
        GetPage(
          name: _manageMaster,
          page: () => const ManageMasterView(),
          binding: ManageMasterBinding(),
          children: [
            GetPage(
              name: _createMaster,
              page: () => const FormMaster(),
              binding: FormMasterBinding(),
            ),
            GetPage(
              name: _deleteMaster,
              page: () => const FormDeleteMasterView(),
              binding: DeleteMasterBinding(),
            ),
          ],
        ),
        GetPage(
          name: _responseUpdateFee,
          page: () => const ResponseUpdateFee(),
          binding: ResponseUpdateFeeBinding(),
        ),
      ],
    );
  }
}
