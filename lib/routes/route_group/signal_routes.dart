import 'package:get/get.dart';
import 'package:gic_mobile/pages/signal/bindings/execute_signal_binding.dart';
import 'package:gic_mobile/pages/signal/bindings/manage_signal_binding.dart';
import 'package:gic_mobile/pages/signal/bindings/provider_update_fee_response_binding.dart';
import 'package:gic_mobile/pages/signal/bindings/provider_update_fee_confirmation_binding.dart';
import 'package:gic_mobile/pages/signal/bindings/signal_post_comment_binding.dart';
import 'package:gic_mobile/pages/signal/bindings/signal_provider_delete_binding.dart';
import 'package:gic_mobile/pages/signal/bindings/signal_provider_list_bindings.dart';
import 'package:gic_mobile/pages/signal/bindings/signal_post_binding.dart';
import 'package:gic_mobile/pages/signal/bindings/signal_provider_detail_binding.dart';
import 'package:gic_mobile/pages/signal/bindings/signal_provider_master_binding.dart';
import 'package:gic_mobile/pages/signal/bindings/signal_provider_master_detail_binding.dart';
import 'package:gic_mobile/pages/signal/bindings/signal_subscribe_binding.dart';
import 'package:gic_mobile/pages/signal/bindings/subscriber_signal_binding.dart';
import 'package:gic_mobile/pages/signal/presentation/views/execute_signal/execute_signal_view.dart';
import 'package:gic_mobile/pages/signal/presentation/views/manage_signal/create_signal_view.dart';
import 'package:gic_mobile/pages/signal/presentation/views/manage_signal/edit_signal_view.dart';
import 'package:gic_mobile/pages/signal/presentation/views/manage_signal/manage_signal_view.dart';
import 'package:gic_mobile/pages/signal/presentation/views/post_comment/post_comment_view.dart';
import 'package:gic_mobile/pages/signal/presentation/views/post_detail/post_detail_view.dart';
import 'package:gic_mobile/pages/signal/presentation/views/provider_detail/provider_detail_view.dart';
import 'package:gic_mobile/pages/signal/presentation/views/provider_master/provider_delete_view.dart';
import 'package:gic_mobile/pages/signal/presentation/views/provider_master/provider_master_detail.dart';
import 'package:gic_mobile/pages/signal/presentation/views/provider_master/provider_master_view.dart';
import 'package:gic_mobile/pages/signal/presentation/views/post_and_provider_list/signal_view.dart';
import 'package:gic_mobile/pages/signal/presentation/views/provider_update_fee/provider_update_fee_confirmation_view.dart';
import 'package:gic_mobile/pages/signal/presentation/views/provider_update_fee/provider_update_fee_response_view.dart';
import 'package:gic_mobile/pages/signal/presentation/views/subscribe_signal/bill_view.dart';
import 'package:gic_mobile/pages/signal/presentation/views/subscriber_signal/subscriber_signal_view.dart';
import 'package:gic_mobile/routes/app_pages.dart';
import 'package:gic_mobile/services/auth_token_service.dart';

final authToken = Get.find<AuthTokenService>();

class SignalRoutes {
  const SignalRoutes._();

  static const main = "/signal";

  static const _postDetail = "/post-signal";

  static const _providerDetail = "/provider-detail";
  static const _providerDelete = "/provider-delete";

  static const _subscribeProvider = "/subscribe";

  static const _subscriber = "/subscriber";
  static const _providerMaster = "/provider-master";
  static const _providerMasterDetail = "/provider-master-detail";

  static const _manageSignal = "/manage-signal";
  static const _createSignal = "/create-signal";
  static const _editSignal = "/edit-signal";

  static const _executeSignal = "/execute-signal";

  static const _executeSignalSuccess = "/execute-signal-success";
  static const _commentSignal = "/comment-signal";

  static const _providerUpdateFeeResponse = "/update-provider-fee";
  static const _providerUpdateFeeConfirmation = "/subscribe-provider-update";

  static String argId = 'id';
  static String argIdProvider = 'idProvider';
  static String argIdPost = 'idPost';
  static String argAccountName = 'accountName';

  static String? getId() => Get.arguments?[argId];

  static String? getIdProvider() => Get.arguments?[argIdProvider];

  static String? getIdPost() => Get.arguments?[argIdPost];

  static String? getAccountName() => Get.arguments?[argAccountName];

  static Future<dynamic> goToProvider(String idProvider) async {
    return await Get.toNamed(main + _providerDetail, arguments: {
      argIdProvider: idProvider,
    });
  }

  static Future<dynamic> goToProviderDelete(
    String idProvider, {
    required String accountName,
  }) async {
    return await Get.toNamed(main + _providerDelete, arguments: {
      argIdProvider: idProvider,
      argAccountName: accountName,
    });
  }

  static Future<dynamic> goToPostDetail(String idPost) async {
    return await Get.toNamed(main + _postDetail, arguments: {
      argIdPost: idPost,
    });
  }

  static Future<dynamic> goToSubscribeProvider(String idProvider) async {
    return await Get.toNamed(main + _subscribeProvider, arguments: {
      argIdProvider: idProvider,
    });
  }

  static Future<dynamic> goToSubscribeProviderUpdate(
      String postId, String providerId) async {
    return await Get.toNamed(
      main + _providerUpdateFeeConfirmation,
      arguments: {
        argIdPost: postId,
        argIdProvider: providerId,
      },
    );
  }

  static Future<dynamic> goToSubscriberSignal(String idProvider) async {
    return await Get.toNamed(main + _subscriber, arguments: {
      argIdProvider: idProvider,
    });
  }

  static Future<dynamic> goToProviderMaster() async {
    return await Get.toNamed(main + _providerMaster);
  }

  static Future<dynamic> goToProviderMasterDetail(String idProvider) async {
    return await Get.toNamed(main + _providerMasterDetail, arguments: {
      argIdProvider: idProvider,
    });
  }

  static Future<dynamic> goToManageSignal(String idProvider) async {
    return await Get.toNamed(main + _manageSignal,
        arguments: {argIdProvider: idProvider});
  }

  static Future<dynamic> goToCreateSignal(String idProvider) async {
    return await Get.toNamed(main + _createSignal, arguments: {
      argIdProvider: idProvider,
    });
  }

  static Future<dynamic> goToEditProviderProfile(String idProvider) async {
    return await Get.toNamed(main + _editSignal,
        arguments: {argIdProvider: idProvider});
  }

  static Future<dynamic> goToExecuteSignal(String idPost) async {
    return await Get.toNamed(
      main + _executeSignal,
      arguments: {argIdPost: idPost},
    );
  }

  static Future<dynamic> goToCommentSignal(String idPost) async {
    if (!authToken.isAuthenticated.value) {
      Get.toNamed(Routes.login);
      return;
    }
    return await Get.toNamed(main + _commentSignal, arguments: {
      argIdPost: idPost,
    });
  }

  // static Future<dynamic> goToResponseUpdateProviderFee(
  //     String providerId) async {
  //   return await Get.toNamed(main + _providerUpdateFeeResponse, arguments: {
  //     argIdProvider: providerId,
  //   });
  // }

  static GetPage getPage() {
    return GetPage(
      name: main,
      page: () => const SignalView(),
      binding: SignalBindings(),
      children: [
        GetPage(
          name: _providerDetail,
          page: () => const ProviderDetailView(),
          binding: SignalProviderBinding(),
        ),
        GetPage(
          name: _providerDelete,
          page: () => const ProviderDeleteView(),
          binding: SignalProviderDeleteBinding(),
        ),
        GetPage(
          name: _postDetail,
          page: () => const PostDetailView(),
          binding: SignalPostBinding(),
        ),
        GetPage(
          name: _subscribeProvider,
          page: () => const BillView(),
          binding: SignalSubscribeBinding(),
        ),
        GetPage(
          name: _subscriber,
          page: () => const SubscriberSignalView(),
          binding: SubscriberSignalBinding(),
        ),
        GetPage(
          name: _providerMaster,
          page: () => const ProviderMasterView(),
          binding: SignalProviderMasterBinding(),
        ),
        GetPage(
          name: _providerMasterDetail,
          page: () => const ProviderMasterDetail(),
          binding: SignalProviderMasterDetailBinding(),
        ),
        GetPage(
          name: _manageSignal,
          page: () => const ManageSignalView(),
          binding: ManageSignalBinding(),
        ),
        GetPage(
          name: _createSignal,
          page: () => const CreateSignalView(),
          binding: ManageSignalBinding(),
        ),
        GetPage(
          name: _editSignal,
          page: () => const EditSignalView(),
          binding: ManageSignalBinding(),
        ),
        GetPage(
          name: _executeSignal,
          page: () => const ExecuteSignalView(),
          binding: ExecuteSignalBinding(),
        ),
        GetPage(
          name: _commentSignal,
          page: () => const PostCommentView(),
          binding: SignalPostCommentBinding(),
        ),
        GetPage(
          name: _providerUpdateFeeResponse,
          page: () => const ProviderUpdateFeeResponseView(),
          binding: ProviderUpdateFeeResponseBinding(),
        ),
        GetPage(
          name: _providerUpdateFeeConfirmation,
          page: () => const ProviderUpdateFeeConfirmationView(),
          binding: ProviderUpdateFeeConfirmationBinding(),
        ),
      ],
    );
  }
}
