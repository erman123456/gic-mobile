import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/signal/data/signal_repo.dart';
import 'package:gic_mobile/pages/signal/domain/entity/post_entity.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/routes/route_group/signal_routes.dart';
import 'package:gic_mobile/services/auth_token_service.dart';
import 'package:gic_mobile/shared/crypto_utils.dart';
import 'package:gic_mobile/shared/status_utils.dart';
import 'package:gic_mobile/shared/user_info_utils.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:share_plus/share_plus.dart';

class PostDetailController extends GetxController {
  final isLoading = false.obs;

  final detailPost = Rxn<PostEntityItem>();

  late String id;

  final ISignalRepository repo;

  PostDetailController(this.repo);

  @override
  void onInit() {
    id = SignalRoutes.getIdPost() ?? '';
    if (id.isEmpty) {
      Get.back();
      return;
    }

    AnalyticsHandler.logEvent(name: 'trc_gic_signal_detail_signal');

    getDetail();

    super.onInit();
  }

  Future<void> getDetail() async {
    isLoading.value = true;
    final res = await repo.getPost(id: int.tryParse(id) ?? -1);
    isLoading.value = false;

    res.fold(
      (l) => errorSnackbar(l),
      (r) => detailPost.value = r,
    );
  }

  Future<void> onTapSubscribe() async {
    final isLoggedIn = Get.find<AuthTokenService>().isAuthenticated;

    if (!isLoggedIn.value) {
      await Get.toNamed(Routes.login);
      getDetail();
      return;
    }

    if (UserInfoUtils().kycStatus != StatusUtil.approved) {
      errorSnackbar('gicTrade.kycNotVerified'.tr);
      return;
    }

    await SignalRoutes.goToSubscribeProvider(
      detailPost.value?.signalProvider?.id.toString() ?? '',
    );

    getDetail();
  }

  Future<void> sharedPost(postId, chosen) async {
    final res = await repo.sharedPost(
      postId: postId.toString(),
      shareTo: chosen,
    );

    res.fold(
      (l) => errorSnackbar(l),
      (r) => getDetail(),
    );
  }

  Future<void> shareChosen(PostEntityItem data) async {
    if (!authToken.isAuthenticated.value) {
      Get.toNamed(Routes.login);
      return;
    }

    AnalyticsHandler.logEvent(name: 'trc_gic_signal_share');

    final postId = data.id;
    final url = '/signal/post-signal?idPost=$postId';
    final encryptedRoutes = CryptoUtils(key: AppConfigs.uniLinksPrivateKey32)
        .encrypt(plainText: url)
        .base64;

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
 
https://www.gicindonesia.com/gic-trade/open/$encryptedRoutes
        ''';

    final shareRes = await Utils.shareFileFromUrlCache(
      data.signalImageThumbnail,
      text: text,
      subject: text,
    );

    // final shareRes = await Share.shareWithResult(text, subject: text);

    if (shareRes.status == ShareResultStatus.success) {
      sharedPost(postId, '');
    }
  }

  Future<void> likeToggle(int postId) async {
    AnalyticsHandler.logEvent(name: 'trc_gic_signal_like');

    final res = await repo.likeToggle(postId: postId.toString());

    res.fold(
      (l) => errorSnackbar(l),
      (r) => getDetail(),
    );
  }
}
