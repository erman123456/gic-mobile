import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class RefreshControllerHelper<T> {
  final isFirstLoad = true.obs;

  /// don't forget to call [refresh] on [onInit]
  final bool initialRefresh;

  int _page = 1;
  final globalKey = GlobalKey();
  final RefreshController refreshCtrl;
  final itemList = RxList<T>();

  final Future<Either<String?, List<T>>> Function(int page) loadList;
  final VoidCallback? onLoadError;
  final VoidCallback? onRefresh;
  final VoidCallback? onLoadSuccess;

  bool get isListEmpty =>
      itemList.isEmpty && isNotProcessing && isFirstLoad.isFalse;

  bool get isNotProcessing => !refreshCtrl.isLoading && !refreshCtrl.isRefresh;

  RefreshControllerHelper({
    required this.loadList,
    this.initialRefresh = true,
    this.onLoadError,
    this.onRefresh,
    this.onLoadSuccess,
  }) : refreshCtrl = RefreshController(initialRefresh: initialRefresh);

  Future<void> requestRefresh() async {
    // check if list is rendered yet
    if (refreshCtrl.position != null) {
      await refreshCtrl.requestRefresh();
    }
  }

  Future<void> refresh() async {
    onRefresh?.call();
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
        if (refreshCtrl.isRefresh) {
          refreshCtrl.refreshFailed();
          return;
        }

        refreshCtrl.loadFailed();

        onLoadError?.call();
      },
      (r) {
        itemList.addAll(r);

        if (r.isEmpty) {
          refreshCtrl.loadNoData();

          if (refreshCtrl.isRefresh || refreshCtrl.initialRefresh) {
            refreshCtrl.refreshCompleted();
          }
          return;
        }

        _page++;
        refreshCtrl.refreshCompleted();
        refreshCtrl.loadComplete();
        onLoadSuccess?.call();
      },
    );
  }
}
