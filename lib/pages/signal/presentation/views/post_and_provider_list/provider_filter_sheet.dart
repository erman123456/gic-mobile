import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/signal/presentation/controllers/signal_controller.dart';
import 'package:styled_widget/styled_widget.dart';

class ProviderFilterSheet extends GetView<SignalController> {
  const ProviderFilterSheet({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _buildContent().parent(_buildCard);
  }

  Widget _buildCard({required Widget child}) {
    const radius = Radius.circular(10);
    const cardBorder = BorderRadius.only(topLeft: radius, topRight: radius);

    return Styled.widget(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 4, width: 30)
              .decorated(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(4),
              )
              .alignment(Alignment.topCenter)
              .padding(top: 8),
          child.padding(
            horizontal: Dimens.horizontalPadding,
            vertical: 12,
          ),
        ],
      ),
    ).decorated(
      color: Colors.white,
      borderRadius: cardBorder,
    );
  }

  Widget _buildContent() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Filter',
          style: GicTextStyle.h5,
          textAlign: TextAlign.start,
        ),
        const SizedBox(height: 8),
        body(),
      ],
    ).padding(vertical: 12);
  }

  Widget body() {
    return Obx(() {
      final providerSignalFilter = controller.providerSignalFilter.value;
      if (providerSignalFilter == null) {
        return const Center(child: CircularProgressIndicator());
      }
      return [
        Text('${'socialTrade.followingList.subFee'.tr} :',
                style: GicTextStyle.h6Bold)
            .padding(vertical: 10),
        gridviewList(list: providerSignalFilter.price, isMultiSelect: false),
        const SizedBox(height: 20),
        Text('${'label.sortBy'.tr} :', style: GicTextStyle.h6Bold),
        const SizedBox(height: 10),
        gridviewList(list: providerSignalFilter.order, isMultiSelect: true),
      ].toColumn(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start);
    });
  }

  Widget gridviewList(
      {required List<ItemEntity> list, required bool isMultiSelect}) {
    return GridView.count(
      crossAxisCount: 2,
      childAspectRatio: 5,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      children: List.generate(list.length, (index) {
        final item = list[index];
        return _buttonSelection(item, isMultiSelect);
      }),
    ).height((list.length / 2).ceil() * 50);
  }

  Widget _buttonSelection(ItemEntity item, isMultiSelection) {
    return Obx(
      () {
        final isActive = isMultiSelection
            ? controller.multiIdentify.map((element) => element.name).toList().contains(item.name)
            : controller.identify.value?.name == item.name;
        return ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: isActive ? GicColors.deepOrange : GicColors.white,
            side: BorderSide(
              color: isActive ? GicColors.orange1 : GicColors.black1,
            ),
          ),
          onPressed: () => isMultiSelection
              ? controller.multiSelectionHandler(item)
              : controller.selectionHandler(item),
          child: Text(
            item.name,
            style: GicTextStyle.label.copyWith(
                color: isActive ? GicColors.orange1 : GicColors.black1),
            textAlign: TextAlign.center,
          ).width(double.infinity),
        );
      },
    );
  }
}
