import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/common/entity/faq_list_entity.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/signal/data/signal_repo.dart';
import 'package:gic_mobile/pages/signal/domain/entity/followed_provider_entity.dart';
import 'package:gic_mobile/pages/signal/domain/entity/post_entity.dart';
import 'package:gic_mobile/pages/signal/domain/entity/provider_detail_entity.dart';
import 'package:gic_mobile/pages/signal/domain/entity/provider_signal_filter_entity.dart';
import 'package:gic_mobile/pages/signal/presentation/views/post_and_provider_list/filter_sheet.dart';
import 'package:gic_mobile/pages/signal/presentation/views/post_and_provider_list/provider_filter_sheet.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';
import 'package:gic_mobile/shared/status_utils.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:share_plus/share_plus.dart';

class SignalController extends GetxController {
  final accountType = Rxn<int>();
  final identify = Rxn<ItemEntity>();
  final multiIdentify = RxList<ItemEntity>();
  final suggestion = RxList<ItemEntity>();
  final authToken = Get.find<AuthTokenService>();
  final faqLists = <FaqListEntity>[].obs;

  final filteredAccuracy = 0.obs;
  final listFilterAccuracy = <ItemEntity>[].obs;

  final filteredAccountType = 0.obs;
  final listFilterAccountType = <ItemEntity>[].obs;
  final providerSignalFilter = Rxn<ProviderSignalFilterEntity>();

  final signalProviderType = <ItemEntity>[].obs;

  late RefreshControllerHelper<PostEntityItem> postRefresh =
      RefreshControllerHelper<PostEntityItem>(
    loadList: (page) => repo.getAllPost(
      page: page,
    ),
  );

  final searchAllProviderCtrl = TextEditingController();
  late RefreshControllerHelper<ProviderDetailEntity> providerRefresh =
      RefreshControllerHelper<ProviderDetailEntity>(loadList: (page) {
    final orderFilter = multiIdentify.map((element) => element.id).toList();
    return repo.getProviderListWithFilter(
      page: page,
      providerName: searchAllProviderCtrl.text,
      accType: accountType.value,
      priceFilter: identify.value?.id,
      orderFilter: orderFilter.join(','),
    );
  });

  final searchFollowedProviderCtrl = TextEditingController();

  late RefreshControllerHelper<FollowedProviderEntity> followedProviderHelper =
      RefreshControllerHelper<FollowedProviderEntity>(
    initialRefresh: false,
    loadList: (page) {
      return repo.getFollowedProvider(
        providerName: searchFollowedProviderCtrl.text,
        page: page,
        limit: 10,
      );
    },
  );

  final searchDebounceTag = 'search-debounce';

  final searchFollowedDebounceTag = 'search-followed-debounce';

  final ISignalRepository repo;

  SignalController(this.repo);

  @override
  void onInit() {
    Get.find<AuthTokenService>().onAuthenticated(
      () => followedProviderHelper.refresh(),
    );

    searchAllProviderCtrl.addListener(searchTextListener);
    searchFollowedProviderCtrl.addListener(searchFollowedTextListener);

    _getFaq();

    AnalyticsHandler.logEvent(name: 'trc_gic_signal');
    getSignalProviderType();
    super.onInit();
  }

  @override
  void dispose() {
    EasyDebounce.cancel(searchDebounceTag);
    EasyDebounce.cancel(searchFollowedDebounceTag);
    super.dispose();
  }

  void searchTextListener() {
    const debounceDuration = Duration(milliseconds: 1000);
    EasyDebounce.debounce(searchDebounceTag, debounceDuration, () async {
      providerRefresh.requestRefresh();
    });
  }

  void searchFollowedTextListener() {
    const debounceDuration = Duration(milliseconds: 1000);
    EasyDebounce.debounce(searchFollowedDebounceTag, debounceDuration,
        () async {
      followedProviderHelper.requestRefresh();
    });
  }

  void showFilter() {
    Get.bottomSheet(const FilterSheet(), isScrollControlled: true);
  }

  void showPostFilter() {
    getProviderSignalFilter();
    Get.bottomSheet(const ProviderFilterSheet(), isScrollControlled: true);
  }

  void applyFilter() {
    if (Get.isBottomSheetOpen ?? false) {
      Get.back();
    }

    providerRefresh.requestRefresh();
  }

  void clearFilter() {
    searchAllProviderCtrl.text = '';
    filteredAccuracy.value = 0;
    filteredAccountType.value = 0;

    if (Get.isBottomSheetOpen ?? false) {
      Get.back();
    }

    providerRefresh.requestRefresh();
  }

  Future<void> loadFilterOption() async {
    listFilterAccuracy.value = [
      ItemEntity(id: 0, name: 'Belum Diatur'),
      ItemEntity(id: 1, name: '≤ 20%'),
      ItemEntity(id: 2, name: '20% - 30%'),
      ItemEntity(id: 3, name: '31% - 50%'),
      ItemEntity(id: 4, name: '51% - 90%'),
      ItemEntity(id: 5, name: '≥ 90%'),
    ];

    listFilterAccountType.value = [
      ItemEntity(id: 0, name: 'Gratis'),
      ItemEntity(id: 1, name: 'Premium'),
    ];
  }

  Future<void> _getFaq() async {
    final res = await repo.getFaq(slugName: 'gic-signal');
    res.fold(
      (l) => errorSnackbar(l),
      (r) => faqLists.value = r,
    );
  }

  Future<void> onTapSubscribe(String idProvider) async {
    final isLoggedIn = Get.find<AuthTokenService>().isAuthenticated;

    if (!isLoggedIn.value) {
      await Get.toNamed(Routes.login);
      return;
    }

    if (UserInfoUtils().kycStatus != StatusUtil.approved) {
      errorSnackbar('gicTrade.kycNotVerified'.tr);
      return;
    }

    await SignalRoutes.goToSubscribeProvider(idProvider);

    postRefresh.requestRefresh();
    loadFilterOption();
  }

  Future<void> likeToggle(int postId) async {
    if (!authToken.isAuthenticated.value) {
      Get.toNamed(Routes.login);
      return;
    }

    AnalyticsHandler.logEvent(name: 'trc_gic_signal_like');

    final res = await repo.likeToggle(postId: postId.toString());

    res.fold(
      (l) => errorSnackbar(l),
      (r) => postRefresh.itemList.value = postRefresh.itemList.map((item) {
        if (item.id == postId) {
          final count =
              item.isLiked ? item.totalLikes - 1 : item.totalLikes + 1;
          return item.copyWith(
            isLiked: !item.isLiked,
            totalLikes: count,
          );
        }
        return item;
      }).toList(),
    );
  }

  Future<void> sharedPost(postId, chosen) async {
    final res = await repo.sharedPost(
      postId: postId.toString(),
      shareTo: chosen,
    );

    res.fold(
      (l) => errorSnackbar(l),
      (r) => postRefresh.itemList.value = postRefresh.itemList.map((item) {
        if (item.id == postId) {
          return item.copyWith(
            totalShares: item.totalShares + 1,
          );
        }
        return item;
      }).toList(),
    );
  }

  Future<void> sharePost(PostEntityItem data) async {
    if (!authToken.isAuthenticated.value) {
      Get.toNamed(Routes.login);
      return;
    }

    AnalyticsHandler.logEvent(name: 'trc_gic_signal_share');

    final postId = data.id;
    final text = '''
${'label.signalName'.tr} : ${data.signalTitle}
${data.signalType.name} (${data.signalPair.name})
Open Price : ${data.signalOpenPosition}
Take Profit : ${data.signalTakeProfit} 
Stop Loss : ${data.signalStopLoss}

${'text.sharePost'.tr}

Link Download :
 IOS : https://apps.apple.com/id/app/gictrade/id1590171366
 Android : https://play.google.com/store/apps/details?id=com.gicindonesia.mobile
        ''';

    final shareRes = await Utils.shareFileFromUrlCache(
      data.signalImageThumbnail,
      text: text,
      subject: text,
    );

    if (shareRes.status == ShareResultStatus.success) {
      sharedPost(postId, '');
    }
  }

  Future<void> getSignalProviderType() async {
    final res = await repo.getSignalProviderType();
    res.fold((l) {
      errorSnackbar(l);
    }, (r) {
      signalProviderType.value = r;
      accountType.value = r[0].id;
    });
  }

  Future<void> getProviderSignalFilter() async {
    final res = await repo.getProviderSignalFilter();
    res.fold(
      (l) => errorSnackbar(l),
      (r) => providerSignalFilter.value = r,
    );
  }

  void selectionHandler(ItemEntity item) {
    suggestion.removeWhere((element) => element == identify.value);
    suggestion.add(item);
    identify.value = item;
    providerRefresh.requestRefresh();
  }

  void multiSelectionHandler(ItemEntity item) {
    final exist = multiIdentify
        .map((element) => element.name)
        .toList()
        .contains(item.name);
    exist
        ? {
            multiIdentify.removeWhere((element) => element.name == item.name),
            suggestion.removeWhere((element) => element.name == item.name)
          }
        : {
            multiIdentify.add(item),
            suggestion.add(item),
          };
    providerRefresh.requestRefresh();
  }

  void removeSuggestion(ItemEntity item) {
    if (identify.value?.name == item.name) {
      identify.value = null;
    }
    multiIdentify.removeWhere((element) => element.name == item.name);
    suggestion.removeWhere((element) => element.name == item.name);
    providerRefresh.requestRefresh();
  }
}
