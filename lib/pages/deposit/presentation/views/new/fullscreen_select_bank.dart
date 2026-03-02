import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/common/entity/app_features_entity.dart';
import 'package:gic_mobile/pages/deposit/domain/entity/list_options_entity.dart';
import 'package:gic_mobile/pages/deposit/presentation/controllers/deposit_controller.dart';
import 'package:gic_mobile/shared/widget/default_app_bar.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/default_menu_item.dart';
import 'package:styled_widget/styled_widget.dart';

class FullScreenSelectBank extends GetView<DepositController> {
  final String titleText;
  final BankListEntity selectedItem;
  final ListOptionsEntity depositMethod;
  final Function(BankListEntity) onChanged;
  final bool isRequired;
  final bool isTrailingTextColor;

  const FullScreenSelectBank({
    Key? key,
    required this.titleText,
    required this.selectedItem,
    required this.depositMethod,
    required this.onChanged,
    this.isRequired = true,
    this.isTrailingTextColor = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final itemLabel = selectedItem.name.isEmpty ? 'btnSelect'.tr : '';
    final paymentMethod =
        selectedItem.depositType == DepositController.depositTypeAuto ||
                selectedItem.depositType == DepositController.depositTypeDuitku
            ? 'label.autoDeposit'.tr
            : 'label.manualDeposit'.tr;

    return DefaultMenuItem(
      titleWidget: selectedItem.name.isNotEmpty
          ? [
              DefaultImageNetwork(
                imageUrl: selectedItem.icon,
                width: 30,
                height: 30,
              ),
              const SizedBox(width: 10),
              Text(
                selectedItem.name,
                style: GicTextStyle.body4,
              ),
              const SizedBox(width: 5),
              Visibility(
                visible: selectedItem.subIcon.isNotEmpty,
                child: DefaultImageNetwork(
                  imageUrl: selectedItem.subIcon,
                  height: 10,
                  width: 30,
                ).padding(right: 5),
              ),
              Text(
                '- $paymentMethod',
                style: GicTextStyle.body4,
              ),
            ].toRow(mainAxisSize: MainAxisSize.min)
          : RichText(
              text: TextSpan(
                style: GicTextStyle.caption1.copyWith(color: GicColors.black2),
                children: [
                  TextSpan(text: titleText),
                  TextSpan(
                    text: isRequired ? ' *' : '',
                    style: const TextStyle(color: GicColors.red),
                  )
                ],
              ),
            ),
      trailingText: itemLabel,
      trailingTextColor: isTrailingTextColor ? GicColors.orange1 : null,
    ).border(bottom: .5, color: const Color(0xFFE8E8E8)).ripple().gestures(
      onTap: () async {
        final BankListEntity? res = await Get.to(() => _buildSelectScreen());
        if (res != null) {
          onChanged(res);
        }
      },
    );
  }

  Widget _buildSelectScreen() {
    // final listItemWidget = items.mapIndexed(
    //   (i, item) {
    //     // compare by value, not hash
    //     final isSelected =
    //         selectedItem.name.isEmpty ? false : selectedItem.id == item.id;
    //     var manualIndexing = 0;
    //     manualIndexing++;
    //     final autoDeposit = (item.depositType ==
    //             DepositController.depositTypeAuto) ||
    //         (selectedItem.depositType == DepositController.depositTypeDuitku);
    //     final manualDeposit =
    //         item.depositType == DepositController.depositTypeManual;
    //     return Column(
    //       mainAxisSize: MainAxisSize.min,
    //       crossAxisAlignment: CrossAxisAlignment.start,
    //       children: [
    //         Visibility(
    //           visible: (autoDeposit && i == 0) ||
    //               (manualDeposit && manualIndexing == 1),
    //           child: Text(
    //             autoDeposit && i == 0
    //                 ? 'label.autoDeposit'.tr
    //                 : 'label.manualDeposit'.tr,
    //             style: GicTextStyle.body2,
    //           ).padding(top: 15, bottom: 10),
    //         ),
    //         ListTile(
    //           minVerticalPadding: 2,
    //           visualDensity: const VisualDensity(horizontal: 0, vertical: -4),
    //           onTap: () => Get.back(result: item),
    //           leading: DefaultImageNetwork(
    //             imageUrl: item.icon,
    //             width: 40,
    //             height: 40,
    //           ),
    //           title: [
    //             Text(item.name, style: GicTextStyle.body4),
    //             const SizedBox(width: 5),
    //             Visibility(
    //               visible: item.subIcon.isNotEmpty,
    //               child: DefaultImageNetwork(
    //                 imageUrl: item.subIcon,
    //                 height: 10,
    //                 width: 30,
    //               ),
    //             ),
    //           ].toRow(mainAxisSize: MainAxisSize.min),
    //           subtitle: Text(item.description, style: GicTextStyle.caption1),
    //           trailing: Visibility(
    //             visible: isSelected,
    //             child: SvgPicture.asset(Assets.check),
    //           ),
    //         ),
    //         const Divider(
    //           thickness: 1,
    //         ),
    //       ],
    //     ).padding(horizontal: 16);
    //   },
    // ).toList();

    return Scaffold(
      appBar: DefaultAppBar(title: titleText),
      body: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('label.autoDeposit'.tr, style: GicTextStyle.body2)
              .padding(horizontal: 16, top: 16),
          _listMethod(depositMethod.auto).constrained(maxHeight: .55.sh),
          Text('label.manualDeposit'.tr, style: GicTextStyle.body2)
              .padding(horizontal: 16, top: 16),
          _listMethod(depositMethod.manual).constrained(maxHeight: .4.sh),
        ],
      ),
    );
  }

  AppFeaturesEntity? getAppFeatureStatusFromBankItem(BankListEntity item) {
    switch (item.depositType) {
      case DepositController.depositTypeAuto:
        return controller.featAutoBca.value;
      case DepositController.depositTypeDuitku:
        return controller.featDuitku.value;
      default:
        return controller.featManual.value;
    }
  }

  Widget _listMethod(List<BankListEntity> list) {
    return ListView.separated(
      physics: const ClampingScrollPhysics(),
      shrinkWrap: true,
      itemCount: list.length,
      separatorBuilder: (_, __) =>
          const Divider(color: GicColors.black4, height: 1),
      itemBuilder: (_, i) {
        final currItem = list[i];
        final appFeatureStatus = getAppFeatureStatusFromBankItem(currItem);

        return ListTile(
          visualDensity: VisualDensity.compact,
          onTap: (appFeatureStatus?.isActive ?? false)
              ? () => Get.back(result: currItem)
              : null,
          leading: DefaultImageNetwork(
              imageUrl: currItem.icon, width: 35, height: 35),
          title: Row(
            children: [
              Text(currItem.name, style: GicTextStyle.body3),
              const SizedBox(width: 4),
              Visibility(
                visible: currItem.subIcon.isNotEmpty,
                child: DefaultImageNetwork(
                  imageUrl: currItem.subIcon,
                  height: 15,
                  fit: BoxFit.contain,
                ),
              ),
            ],
          ),
          subtitle: (appFeatureStatus?.isActive ?? false)
              ? null
              : Text(
                  appFeatureStatus?.description ?? '',
                  style:
                      GicTextStyle.caption2.copyWith(color: GicColors.black3),
                ),
          trailing: Visibility(
            visible: currItem == selectedItem,
            child: SvgPicture.asset(Assets.check),
          ),
        ).opacity((appFeatureStatus?.isActive ?? false) ? 1 : .4);
      },
    );
  }
}
