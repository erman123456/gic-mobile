import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:horizontal_data_table/horizontal_data_table.dart';

import 'widget/utils.dart';

class HdtControllerHelper<T> {
  final isFirstLoad = true.obs;

  final bool initialRefresh;

  int _page = 1;
  final globalKey = GlobalKey();
  final HDTRefreshController hdtCtrl;
  final itemList = RxList<T>();

  final Future<Either<String?, List<T>>> Function(int page) loadList;
  final VoidCallback? onLoadError;
  final VoidCallback? onLoadSuccess;

  bool get isListEmpty => itemList.isEmpty && isNotProcessing;

  bool get isNotProcessing =>
      !(hdtCtrl.refreshControllers[0].isLoading) &&
      !(hdtCtrl.refreshControllers[0].isRefresh);

  HdtControllerHelper({
    required this.loadList,
    this.initialRefresh = true,
    this.onLoadError,
    this.onLoadSuccess,
  }) : hdtCtrl = HDTRefreshController() {
    if (initialRefresh) {
      Utils.delay().then(
        (value) => hdtCtrl.refreshControllers[0].requestRefresh(),
      );
    }
  }

  Future<void> requestRefresh() async {
    await hdtCtrl.refreshControllers[0].requestRefresh();
  }

  Future<void> refresh() async {
    _page = 1;
    itemList.clear();

    await loadMore();
  }

  Future<void> loadMore() async {
    final res = await loadList(_page);
    isFirstLoad.value = false;

    // refreshCtrl;
    res.fold(
      (l) {
        errorSnackbar(l);
        if (hdtCtrl.refreshControllers[0].isRefresh) {
          hdtCtrl.refreshFailed();
          return;
        }

        hdtCtrl.loadFailed();

        onLoadError?.call();
      },
      (r) {
        itemList.addAll(r);

        if (r.isEmpty) {
          hdtCtrl.loadNoData();

          if ((hdtCtrl.refreshControllers[0].isRefresh) ||
              (hdtCtrl.refreshControllers[0].initialRefresh)) {
            hdtCtrl.refreshCompleted();
          }
          return;
        }

        _page++;
        hdtCtrl.refreshCompleted();
        hdtCtrl.loadComplete();

        onLoadSuccess?.call();
      },
    );
  }
}
