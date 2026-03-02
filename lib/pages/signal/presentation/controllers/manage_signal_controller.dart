import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/signal/data/signal_repo.dart';
import 'package:gic_mobile/pages/signal/domain/entity/post_entity.dart';
import 'package:gic_mobile/pages/signal/domain/entity/provider_detail_entity.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/signal_controller.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/task_success_view.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:image_picker/image_picker.dart';

class ManageSignalController extends GetxController {
  final idPost = 0.obs;
  final isLoading = false.obs;
  final canSubmit = false.obs;

  final formKey = GlobalKey<FormState>();
  final signalTitleCtrl = TextEditingController();
  final signalBodyCtrl = TextEditingController();
  final signalOpenPositionCtrl = TextEditingController();
  final signalTKCtrl = TextEditingController();
  final signalSLCtrl = TextEditingController();
  final selectedOption = Rxn<int>(1);

  final signalCreateInfo = Rxn<String>();
  final signalType = <ItemEntity>[].obs;

  final Rxn<Tuple2<int, String>> pairSelection = Rxn();
  late RxList<Tuple2<int, String>> pairSelectionList =
      <Tuple2<int, String>>[].obs;

  final photoPath = ''.obs;
  final signalImageThumbnail = ''.obs;

  final detailData = Rxn<ProviderDetailEntity>();

  late String idProvider;

  late RefreshControllerHelper<PostEntityItem> signalPostHelper =
      RefreshControllerHelper<PostEntityItem>(
    loadList: (page) => repo.getPostByProvider(
      idProvider: idProvider,
      page: page,
      limit: 10,
    ),
  );

  final ISignalRepository repo;

  ManageSignalController(this.repo);

  @override
  void onInit() {
    idProvider = SignalRoutes.getIdProvider() ?? '';
    if (idProvider.isEmpty) {
      Get.back();
      return;
    }
    getSignalType();
    getDetail(idProvider);
    getSignalPair();
    getInfoSignalCreate();
    super.onInit();
  }

  void validateForm() {
    final formValid = formKey.currentState?.validate() ?? false;
    if (formValid) {
      canSubmit.value = true;
    }
  }

  void onChangeAction(val) {
    selectedOption.value = val;
  }

  Future<void> getInfoSignalCreate() async {
    final res = await repo.getInfoGuide(slugName: 'signal-create');
    res.fold(
      (l) => null,
      (r) => signalCreateInfo.value = r.description,
    );
  }

  Future<void> changeImageByGallery() async {
    final picker = ImagePicker();
    await picker
        .pickImage(
      source: ImageSource.gallery,
    )
        .then((value) {
      final result = value?.path;
      photoPath.value = result!;
      signalImageThumbnail.value = '';
    });
  }

  Future<void> getSignalType() async {
    final res = await repo.getSignalType();
    res.fold((l) {
      errorSnackbar(l);
    }, (r) {
      signalType.value = r;
    });
  }

// get register option data list
  Future<void> getSignalPair() async {
    final res = await repo.getSignalPair();
    res.fold(
      (l) {
        errorSnackbar(l);
      },
      (r) {
        for (final item in r) {
          pairSelectionList
              .add(Tuple2(int.parse(item.id.toString()), item.name.toString()));
        }
      },
    );
  }

  Future<void> getDetail(String id) async {
    isLoading.value = true;

    final res = await repo.getProviderDetail(idProvider: id);
    res.fold(
      (l) => errorSnackbar(l),
      (r) => detailData.value = r,
    );

    isLoading.value = false;
  }

  Future<void> signalPostCreate() async {
    if (pairSelection.value == null) {
      errorSnackbar('message.pairSelectionValidate'.tr);
      return;
    } else if (photoPath.value.isEmpty) {
      errorSnackbar('message.imageValidate'.tr);
      return;
    }
    isLoading.value = true;
    final res = await repo.signalPostCreate(
        signalProviderId: int.parse(idProvider),
        signalTitle: signalTitleCtrl.text,
        signalBody: signalBodyCtrl.text,
        signalTypeId: int.parse(selectedOption.string),
        signalPairId: pairSelection.value?.value1 ?? 0,
        signalOpenPosition: double.parse(signalOpenPositionCtrl.text),
        signalTakeProfit: double.parse(signalTKCtrl.text),
        signalStopLoss: double.parse(signalSLCtrl.text),
        signalImageThumbnail: photoPath.value);

    res.fold(
      (l) => errorSnackbar(l),
      (r) {
        Utils.isControllerRegisteredThen<SignalController>((ctrl) {
          ctrl.postRefresh.refresh();
          ctrl.providerRefresh.refresh();
          ctrl.followedProviderHelper.refresh();
        });
        Utils.isControllerRegisteredThen<ManageSignalController>((ctrl) {
          ctrl.signalPostHelper.refresh();
        });

        Get.off(
          () => TaskSuccessView(
            appBarTitle: 'signal.post.success.appbarTitle'.tr,
            disableBackButton: true,
            iconPath: Assets.panaIllustVisualData,
            isPngImage: true,
            text1: 'signal.post.success.title'.tr,
            text2: 'signal.post.success.subTitle'.tr,
            textColor2: GicColors.black1,
            textButton: 'signal.post.success.backToDetail'.tr,
            onTapButton: () => Get.back(result: true),
          ),
        );
      },
    );
    isLoading.value = false;
  }

  Future<void> editSignalPost(int id) async {
    idPost.value = id;
    final res = await repo.getPost(id: id);
    await repo.getPost(id: id);
    res.fold((l) => errorSnackbar(l), (r) {
      var data = r;
      signalTitleCtrl.text = data.signalTitle;
      signalBodyCtrl.text = data.signalBody;
      selectedOption.value = data.signalType.id;
      pairSelection.value = Tuple2(data.signalPair.id, data.signalPair.name);
      signalOpenPositionCtrl.text = data.signalOpenPosition.toString();
      signalTKCtrl.text = data.signalTakeProfit.toString();
      signalSLCtrl.text = data.signalStopLoss.toString();
      signalImageThumbnail.value = data.signalImageThumbnail;
      SignalRoutes.goToEditProviderProfile(id.toString());
    });
  }

  Future<void> signalPostUpdate() async {
    isLoading.value = true;
    final res = await repo.signalPostUpdate(
        id: idPost.toString(),
        signalProviderId: int.parse(idProvider),
        signalTitle: signalTitleCtrl.text,
        signalBody: signalBodyCtrl.text,
        signalTypeId: int.parse(selectedOption.string),
        signalPairId: pairSelection.value?.value1 ?? 0,
        signalOpenPosition: double.parse(signalOpenPositionCtrl.text),
        signalTakeProfit: double.parse(signalTKCtrl.text),
        signalStopLoss: double.parse(signalSLCtrl.text),
        signalImageThumbnail:
            signalImageThumbnail.value.isNotEmpty ? '' : photoPath.value);
    res.fold((l) {
      errorSnackbar(l);
    }, (r) {
      signalPostHelper.refresh();
      signalTitleCtrl.clear();
      signalBodyCtrl.clear();
      selectedOption.value = 1;
      pairSelection.value = Tuple2(0, 'btnSelect'.tr);
      signalOpenPositionCtrl.clear();
      signalTKCtrl.clear();
      signalSLCtrl.clear();
      signalImageThumbnail.value = '';
      Get.back(closeOverlays: true);
      successSnackbar('signal.message.updateSuccess'.tr);
    });
    isLoading.value = false;
  }
}
