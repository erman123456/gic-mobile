import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_controller.dart';
import 'package:gic_mobile/shared/widget/default_image_asset.dart';
import 'package:gic_mobile/shared/widget/default_image_file.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_shimmer.dart';
import 'package:styled_widget/styled_widget.dart';

import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';

class HeaderProfile extends GetView<ProfileController> {
  final String email;
  final String iconPath;
  final String memberStatus;
  final int memberStatusId;
  final VoidCallback? onTap;

  const HeaderProfile({
    Key? key,
    required this.email,
    required this.memberStatusId,
    required this.iconPath,
    required this.memberStatus,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: _leading(),
      title: _title(),
      subtitle: _subtitle(),
      onTap: onTap,
      trailing: const Icon(Icons.keyboard_arrow_right),
      isThreeLine: true,
    );
  }

  Widget _leading() {
    return InkWell(
      onTap: () async {
        Get.dialog(
          Obx(
            () => (controller.isLoading.value)
                ? const SizedBox(
                    height: 24.0,
                    width: 24.0,
                    child: CircularProgressIndicator(),
                  ).center()
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      iconPath != ''
                          ? Obx(
                              () => (controller.photoPath.value != '')
                                  ? DefaultImageFile(
                                      file: File(controller.photoPath.value),
                                      width: 200,
                                      height: 200,
                                    )
                                  : DefaultImageNetwork(
                                      imageUrl: iconPath,
                                      width: 200,
                                      height: 200,
                                    ),
                            )
                          : const DefaultImageAsset(
                              asset: Assets.userImg,
                              width: 200,
                              height: 200,
                            ).paddingAll(64).alignment(Alignment.center),
                      Wrap(
                        spacing: 8.0, // gap between adjacent chips
                        runSpacing: 4.0, // gap between lines
                        children: <Widget>[
                          ElevatedButton(
                            onPressed: () => controller.changeImageByGallery(),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              side: const BorderSide(color: GicColors.orange1),
                              fixedSize: const Size(140, 37),
                            ),
                            child: Text(
                              'label.uploadPhoto'.tr,
                              style: GicTextStyle.h6
                                  .copyWith(color: GicColors.orange1),
                            ),
                          ).marginOnly(right: 10),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              fixedSize: const Size(140, 0),
                            ),
                            onPressed: () =>
                                controller.changePhotoProfileSave(),
                            child: Text(
                              'btnSave'.tr,
                              style:
                                  GicTextStyle.h6.copyWith(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ).marginOnly(top: 200),
          ),
          barrierDismissible: true,
        ).then(
          (value) {
            if (value == null) {
              controller.photoPathClear();
            }
          },
        );
      },
      child: iconPath != ''
          ? DefaultImageNetwork(imageUrl: iconPath, width: 42, height: 42)
          : const DefaultImageAsset(
              asset: Assets.userImg,
              width: 42,
              height: 42,
            ),
    );
  }

  Widget _title() {
    return Text(
      email,
      style: GicTextStyle.h5.copyWith(color: GicColors.black1),
    );
  }

  Widget _subtitle() {
    return Obx(() {
      if (controller.isLoading.value) {
        return const DefaultShimmer(height: 24, width: 128);
      }

      return Row(
        children: <Widget>[
          if (memberStatusId == 2)
            Align(
              alignment: Alignment.centerLeft,
              child: Container(
                decoration: const BoxDecoration(
                    shape: BoxShape.circle, color: Colors.blue),
                child: const Padding(
                  padding: EdgeInsets.all(3.0),
                  child: Icon(
                    Icons.check,
                    size: 10,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: Container(
                margin: const EdgeInsets.only(left: 2),
                child: Text(
                  memberStatus,
                  style: GicTextStyle.caption1.copyWith(
                      color: memberStatusId == 2
                          ? GicColors.blue1
                          : GicColors.orange1),
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}
