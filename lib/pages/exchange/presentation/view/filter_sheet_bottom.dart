import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/exchange/presentation/controllers/exchange_controller.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';

class FilterSheetBottom extends GetView<ExchangeController> {
  const FilterSheetBottom({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return _buildContent().parent(_buildCard).height(200);
  }

  Widget _buildCard({required Widget child}) {
    const radius = Radius.circular(10);
    const cardBorder = BorderRadius.only(topLeft: radius, topRight: radius);

    return Styled.widget(
      child: Stack(
        children: [
          child.padding(
            horizontal: Dimens.horizontalPadding,
            vertical: 12,
          ),
          const SizedBox(height: 4, width: 30)
              .decorated(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(4),
              )
              .alignment(Alignment.topCenter)
              .padding(top: 8)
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
          'exchange.settings'.tr,
          style: GicTextStyle.h5,
          textAlign: TextAlign.start,
        ),
        _buildForm(),
        const SizedBox(height: 16),
        _buildAction(),
      ],
    ).padding(top: 12);
  }

  Widget _buildForm() {
    return Form(
      key: controller.filterSheetFormKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextFormField(
            controller: controller.slippageCtrl,
            inputFormatters: [CommaTextInputFormatter()],
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            validator: (value) {
              final amount = double.tryParse(value ?? '0') ?? 0;
              if (GetUtils.isLowerThan(
                  double.tryParse(value ?? '0') ?? 0, 0.1)) {
                return 'Min 0.1';
              }
              if (amount > 100) {
                return 'Max 100'.tr;
              }
              return null;
            },
            decoration: InputDecoration(
              labelText: 'form.exchange.slippageToleranceLabel'.tr,
              hintText: 'form.exchange.slippageToleranceHint'.tr,
              suffixText: '%',
            ),
          ),
          // TextFormField(
          //   decoration: InputDecoration(
          //     labelText: 'form.exchange.transactionDeadlineLabel'.tr,
          //     hintText: 'form.exchange.transactionDeadlineHint'.tr,
          //     isDense: true,
          //     suffixIcon: Text(
          //       'exchange.minute'.tr,
          //       textAlign: TextAlign.right,
          //       style: GicTextStyle.body1.copyWith(color: GicColors.black2),
          //     ),
          //   ),
          //   controller: controller.transactionDeadlineLabel,
          //   autovalidateMode: AutovalidateMode.onUserInteraction,
          // ),
        ],
      ),
    );
  }

  Widget _buildAction() {
    return Row(
      children: [
        Expanded(
          child: TextButton(
            onPressed: () => controller.onFilterReset(),
            child: Text('exchange.filterReset'.tr),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              textStyle: GicTextStyle.h5.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
            ),
            onPressed: () => controller.onFilterSet(),
            child: Text('exchange.filterApply'.tr),
          ),
        ),
      ],
    );
  }
}
