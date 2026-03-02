import 'dart:io';

import 'package:get/get.dart';
import 'package:gic_mobile/pages/gic_verse/bindings/claim_all_reward_binding.dart';
import 'package:gic_mobile/pages/gic_verse/bindings/claim_free_nft_binding.dart';
import 'package:gic_mobile/pages/gic_verse/bindings/claim_reward_binding.dart';
import 'package:gic_mobile/pages/gic_verse/bindings/detail_gic_verse_binding.dart';
import 'package:gic_mobile/pages/gic_verse/bindings/gic_verse_binding.dart';
import 'package:gic_mobile/pages/gic_verse/bindings/my_free_nft_binding.dart';
import 'package:gic_mobile/pages/gic_verse/bindings/my_free_nft_detail_binding.dart';
import 'package:gic_mobile/pages/gic_verse/bindings/payment_binding.dart';
import 'package:gic_mobile/pages/gic_verse/bindings/transfer_nft_binding.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/views/claim_all_reward/claim_all_reward_view.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/views/claim_free_nft/claim_free_nft_view.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/views/claim_reward/claim_reward_view.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/views/detail/detail_view.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/views/gic_verse_ios_view.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/views/my_free_nft/my_free_nft_view.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/views/my_free_nft_detail/my_free_nft_detail_view.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/views/payment/payment_view.dart';
import 'package:gic_mobile/pages/gic_verse/bindings/my_nft_detail_binding.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/views/gic_verse_view.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/views/my_nft_detail/my_nft_detail_view.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/views/transfer_nft/transfer_nft_view.dart';

class GicVerseRoutes {
  const GicVerseRoutes._();

  static String argIdBatch = 'idBatch';
  static String argMmId = 'mmId';
  static String argIdMyNft = 'idMyNft';
  static String argType = 'type';

  static String argYear = 'year';
  static String argMonth = 'month';

  static String argIsSpecialClaim = 'isSpecialClaim';

  static String getIdBatch() => Get.arguments?[argIdBatch] ?? '';

  static String getMmId() => Get.arguments?[argMmId] ?? '';

  static String getIdMyNft() => Get.arguments?[argIdMyNft] ?? '';

  static int getType() => Get.arguments?[argType] ?? -1;

  static int getYear() => Get.arguments?[argYear] ?? -1;

  static int getMonth() => Get.arguments?[argMonth] ?? -1;

  static bool? getIsSpecialClaim() => Get.arguments?[argIsSpecialClaim];

  static const main = "/gic-verse";
  static const _detail = "/detail";
  static const _payment = "/payment";

  static const _detailMyNft = "/detail-my-nft";
  static const _claimReward = "/claim-reward";
  static const _transfer = "/transfer";

  static const _claimFree = "/claim-free";
  static const _myFreeNft = "/my-free-nft";
  static const _claimAllReward = "/claim-all-reward";

  static Future<dynamic> goToMain() async {
    return await Get.toNamed(main);
  }

  static Future<dynamic> goToDetail({
    required String mmId,
    required String idBatch,
  }) async {
    return await Get.toNamed(
      main + _detail,
      arguments: {
        argMmId: mmId,
        argIdBatch: idBatch,
      },
    );
  }

  static Future<dynamic> goToPayment({required String mmId}) async {
    return await Get.toNamed(
      main + _payment,
      arguments: {argMmId: mmId},
    );
  }

  static Future<dynamic> goToMyNft({required String idMyNft}) async {
    return await Get.toNamed(
      main + _detailMyNft,
      arguments: {argIdMyNft: idMyNft},
    );
  }

  static Future<dynamic> goToMyFreeNft() async {
    return await Get.toNamed(
      main + _myFreeNft,
    );
  }

  static Future<dynamic> goToClaimAllReward() async {
    return await Get.toNamed(
      main + _claimAllReward,
    );
  }

  static Future<dynamic> goToDetailFreeNft({
    required String idMyNft,
  }) async {
    return await Get.toNamed(
      main + _myFreeNft + _detail,
      arguments: {argIdMyNft: idMyNft},
    );
  }

  static Future<dynamic> goToClaimReward({
    required String idMyNft,
    required int year,
    required int month,
    required bool isSpecialClaim,
  }) async {
    return await Get.toNamed(
      main + _detailMyNft + _claimReward,
      arguments: {
        argIdMyNft: idMyNft,
        argYear: year,
        argMonth: month,
        argIsSpecialClaim: isSpecialClaim,
      },
    );
  }

  static Future<dynamic> goToTransferNft({
    required String idMyNft,
    int type = 1,
  }) async {
    return await Get.toNamed(
      main + _detailMyNft + _transfer,
      arguments: {
        argIdMyNft: idMyNft,
        argType: type,
      },
    );
  }

  static Future<dynamic> goToClaimFreeNft() async {
    return await Get.toNamed(
      main + _claimFree,
    );
  }

  static GetPage getPage() {
    return GetPage(
      name: main,
      page: () =>
          Platform.isIOS ? const GicVerseIosView() : const GicVerseView(),
      binding: GicVerseBinding(),
      children: [
        GetPage(
          name: _detail,
          page: () => const DetailView(),
          binding: DetailGicVerseBinding(),
        ),
        GetPage(
          name: _payment,
          page: () => const PaymentView(),
          binding: PaymentBinding(),
        ),
        GetPage(
          name: _detailMyNft,
          page: () => const MyNftDetailView(),
          binding: MyNftDetailBinding(),
          children: [
            GetPage(
              name: _claimReward,
              page: () => const ClaimRewardView(),
              binding: ClaimRewardBinding(),
            ),
            GetPage(
              name: _transfer,
              page: () => const TransferNftView(),
              binding: TransferNftBinding(),
            ),
          ],
        ),
        GetPage(
          name: _claimFree,
          page: () => const ClaimFreeNftView(),
          binding: ClaimFreeNftBinding(),
        ),
        GetPage(
          name: _myFreeNft,
          page: () => const MyFreeNftView(),
          binding: MyFreeNftBinding(),
          children: [
            GetPage(
              name: _detail,
              page: () => const MyFreeNftDetailView(),
              binding: MyFreeNftDetailBinding(),
            ),
          ],
        ),
        GetPage(
          name: _claimAllReward,
          page: () => const ClaimAllRewardView(),
          binding: ClaimAllRewardBinding(),
        ),
      ],
    );
  }
}
