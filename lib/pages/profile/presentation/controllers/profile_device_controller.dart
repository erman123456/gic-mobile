import 'package:get/get.dart';
import 'package:gic_mobile/config/firebase/analytics_handler.dart';
import 'package:gic_mobile/pages/profile/data/repo/security_repository.dart';
import 'package:gic_mobile/pages/profile/domain/entity/device_list_entity.dart';
import 'package:gic_mobile/shared/refresh_controller_helper.dart';

class ProfileDeviceController extends GetxController {
  late RefreshControllerHelper<DeviceListItemEntity> listItemRefresh;

  final ISecurityRepository repo;

  ProfileDeviceController(this.repo);

  @override
  void onInit() {
    getDevice();
    super.onInit();
  }

  Future<void> getDevice() async {
    AnalyticsHandler.logEvent(name: 'trc_security_device');
    listItemRefresh = RefreshControllerHelper<DeviceListItemEntity>(
      loadList: (page) => repo.getDeviceList(page: page),
    );
  }
}
