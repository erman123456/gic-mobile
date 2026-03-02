import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/profile/presentation/controllers/profile_bank_account_controller.dart';
import 'package:gic_mobile/shared/widget/blank_page.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_submit_button.dart';

class ListBankAccount extends GetView<ProfileBankAccountController> {
  const ListBankAccount({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final lists = controller.userBankAccountList;
    return Scaffold(
      appBar: DefaultAppBar(title: 'label.listBankAccount'.tr),
      body: Obx(() {
        if (lists.isEmpty) {
          return Center(
            child: PageBlankView(
              title: 'bank.nothing.title'.tr,
              subTitle: 'bank.nothing.subTitle'.tr,
              imageSvg: Assets.panaIllustTreasure,
            ),
          );
        } else {
          return ListView.builder(
            itemCount: lists.length,
            itemBuilder: (context, index) {
              final currData = lists[index];
              final String id = lists[index].id.toString();
              return Column(
                children: [
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${currData.bank.bankName} - ${currData.accountNumber}',
                            style: GicTextStyle.caption1
                                .copyWith(color: GicColors.black2),
                          ).marginOnly(bottom: 3),
                          Text(
                            '${'label.pp'.tr} ${currData.accountName}',
                            style: GicTextStyle.caption1
                                .copyWith(color: GicColors.black2),
                          ),
                        ],
                      ),
                      const Spacer(),
                      PopupMenuButton(
                        offset: const Offset(0, 56),
                        icon: SvgPicture.asset(
                          Assets.lIconlyVectorPoint3,
                          width: 15,
                          height: 15,
                          colorFilter: const ColorFilter.mode(GicColors.black1, BlendMode.srcIn),
                        ),
                        onSelected: (selectedValue) {
                          controller.onTapBtnPopup(selectedValue, id);
                        },
                        itemBuilder: (context) {
                          final list = <PopupMenuEntry<int>>[];
                          list.add(
                            PopupMenuItem(
                              value: 1,
                              child: Text(
                                'btnEditAccount'.tr,
                                style: GicTextStyle.caption1
                                    .copyWith(color: GicColors.black2),
                              ),
                            ),
                          );
                          list.add(
                            const PopupMenuDivider(
                              height: 10,
                            ),
                          );
                          list.add(
                            PopupMenuItem(
                              value: 2,
                              child: Text(
                                'btnDeleteAccount'.tr,
                                style: GicTextStyle.caption1
                                    .copyWith(color: GicColors.black2),
                              ),
                            ),
                          );
                          return list;
                        },
                      ),
                    ],
                  ).marginOnly(top: 10, bottom: 10, left: 16),
                  const Divider(),
                ],
              );
            },
          );
        }
      }),
      bottomNavigationBar: DefaultSubmitButton(
        label: 'btnAddAccount'.tr,
        onTap: () => controller.onTapAddAccount(),
      ),
    );
  }
}
