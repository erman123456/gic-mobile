import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/pages/signal/data/signal_repo.dart';
import 'package:gic_mobile/pages/signal/domain/entity/followed_provider_entity.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';

class SubscriberSignalController extends GetxController {
  late String idProvider;

  final searchPatternCtrl = TextEditingController();

  late RefreshControllerHelper<FollowedProviderEntity> providerHelper =
      RefreshControllerHelper<FollowedProviderEntity>(
    loadList: (page) => repo.getSubscriberListById(
      idProvider: idProvider,
      page: page,
      limit: 10,
      subscriberName: searchPatternCtrl.text,
    ),
  );

  final searchDebounceTag = 'search-debounce';

  final ISignalRepository repo;

  SubscriberSignalController(this.repo);

  @override
  void onInit() {
    idProvider = SignalRoutes.getIdProvider() ?? '';
    if (idProvider.isEmpty) {
      Get.back();
      return;
    }

    searchPatternCtrl.addListener(searchTextListener);

    super.onInit();
  }

  @override
  void dispose() {
    EasyDebounce.cancel(searchDebounceTag);
    super.dispose();
  }

  void searchTextListener() {
    const debounceDuration = Duration(milliseconds: 1000);
    EasyDebounce.debounce(searchDebounceTag, debounceDuration, () async {
      providerHelper.refresh();
    });
  }

}
