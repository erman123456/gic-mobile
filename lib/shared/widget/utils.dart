import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/shared/widget/default_image_file.dart';
import 'package:image_picker/image_picker.dart';
import 'package:styled_widget/styled_widget.dart';

import 'bottom_sheet_indicator.dart';
import 'default_image_network.dart';
import 'keyboard_decimal_input.dart';

typedef VoidFutureCallBack = Future<void> Function();

class CommaTextInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    String truncated = newValue.text;
    TextSelection newSelection = newValue.selection;

    final newValueText = newValue.text;
    final oldValueText = oldValue.text;

    if (newValueText.contains(',')) {
      truncated = newValueText.replaceFirst(RegExp(','), '.');
    }

    if (truncated.contains('.')) {
      if (truncated.split('.').length >= 3) {
        return TextEditingValue(
          text: oldValueText,
          selection: oldValue.selection,
        );
      }

      if (truncated.split('.').last.length >= 9) {
        return TextEditingValue(
          text: oldValueText,
          selection: oldValue.selection,
        );
      }
    }

    return TextEditingValue(
      text: truncated,
      selection: newSelection,
    );
  }
}

void errorSnackbar(String? message) {
  if (message == null) {
    return;
  }

  GetSnackBar(
    leftBarIndicatorColor: GicColors.red,
    icon: SvgPicture.asset(Assets.bIconlyCancel),
    titleText: Text(
      'label.error'.tr.capitalize!,
      style: GicTextStyle.h6Bold,
    ),
    messageText: Text(
      message,
      style: GicTextStyle.medium10.copyWith(color: GicColors.black2),
    ),
    forwardAnimationCurve: Curves.easeOutBack,
    backgroundColor: GicColors.orange30,
    snackPosition: SnackPosition.BOTTOM,
    snackStyle: SnackStyle.FLOATING,
    duration: const Duration(seconds: 7),
    isDismissible: true,
    margin: EdgeInsets.symmetric(horizontal: 8, vertical: .1.sh),
    borderRadius: 4,
    mainButton: Text(
      'btnClose'.tr.capitalize!,
      style: GicTextStyle.body5.copyWith(color: GicColors.black3),
    ).padding(horizontal: 16, vertical: 8).ripple().gestures(
      onTap: () {
        if (Get.isSnackbarOpen) {
          Get.back();
        }
      },
    ),
  ).show();
}

void warningSnackbar(String? message) {
  if (message == null) {
    return;
  }

  GetSnackBar(
    leftBarIndicatorColor: GicColors.yellow,
    icon: SvgPicture.asset(Assets.bIconlyWarning),
    titleText: Text(
      'label.warning'.tr.capitalize!,
      style: GicTextStyle.h6Bold,
    ),
    messageText: Text(
      message,
      style: GicTextStyle.medium10.copyWith(color: GicColors.black2),
    ),
    forwardAnimationCurve: Curves.easeOutBack,
    backgroundColor: GicColors.yellow30,
    snackPosition: SnackPosition.BOTTOM,
    snackStyle: SnackStyle.FLOATING,
    duration: const Duration(seconds: 7),
    isDismissible: true,
    margin: EdgeInsets.symmetric(horizontal: 8, vertical: .1.sh),
    borderRadius: 4,
    mainButton: Text(
      'btnClose'.tr.capitalize!,
      style: GicTextStyle.body5.copyWith(color: GicColors.black3),
    ).padding(horizontal: 16, vertical: 8).ripple().gestures(
      onTap: () {
        if (Get.isSnackbarOpen) {
          Get.back();
        }
      },
    ),
  ).show();
}

void successSnackbar(String? message) {
  if (message == null) {
    return;
  }

  GetSnackBar(
    leftBarIndicatorColor: GicColors.green,
    icon: SvgPicture.asset(Assets.bIconlySuccess),
    titleText: Text(
      'label.success'.tr.capitalize!,
      style: GicTextStyle.h6Bold,
    ),
    messageText: Text(
      message,
      style: GicTextStyle.medium10.copyWith(color: GicColors.black2),
    ),
    forwardAnimationCurve: Curves.easeOutBack,
    backgroundColor: GicColors.green30,
    snackPosition: SnackPosition.BOTTOM,
    snackStyle: SnackStyle.FLOATING,
    duration: const Duration(seconds: 7),
    isDismissible: true,
    margin: EdgeInsets.symmetric(horizontal: 8, vertical: .1.sh),
    borderRadius: 4,
    mainButton: Text(
      'btnClose'.tr.capitalize!,
      style: GicTextStyle.body5.copyWith(color: GicColors.black3),
    ).padding(horizontal: 16, vertical: 8).ripple().gestures(
      onTap: () {
        if (Get.isSnackbarOpen) {
          Get.back();
        }
      },
    ),
  ).show();
}

/// show/hide fullscreen progress Dialog
void showProgressDialog({bool show = true}) {
  if (Get.isDialogOpen ?? false) {
    Get.back();
  }

  if (show) {
    Get.dialog(const Center(child: CircularProgressIndicator()));
  }
}

/// Use either [bodyText] or [bodyWidget]
/// if use both, [bodyWidget] will be preferred
Future<void> showConfirmationDialog({
  required String title,
  Rx<bool>? isLoadingConfirm,
  String? bodyText,
  Widget? bodyWidget,
  VoidFutureCallBack? onTapConfirm,
  bool barrierDismissible = true,
  String? labelConfirm,
  String? labelReject,
}) async {
  // yang boleh cuman bodyText atau bodyWidget
  assert((bodyText == null) != (bodyWidget == null));

  isLoadingConfirm ??= false.obs;

  await Get.generalDialog(
    barrierLabel: 'close dialog',
    barrierDismissible: barrierDismissible,
    pageBuilder: (_, __, ___) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.close,
              color: GicColors.black3,
              size: 24,
            )
                .ripple()
                .gestures(onTap: () => Get.back())
                .alignment(Alignment.topRight),
            Text(
              title,
              textAlign: TextAlign.center,
              style: GicTextStyle.h6Bold,
            ),
            const SizedBox(height: 12),
            bodyWidget ?? Text(bodyText ?? '', style: GicTextStyle.body5),
            const SizedBox(height: 28),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: GicColors.orange1)),
                  onPressed: () => Get.back(),
                  child: Text(
                    labelReject ?? 'label.no'.tr,
                    style: GicTextStyle.h6.copyWith(color: GicColors.orange1),
                  ),
                ).expanded(),
                const SizedBox(width: 24),
                Obx(() {
                  final isLoading = isLoadingConfirm?.value ?? false;

                  return ElevatedButton(
                    onPressed: isLoading
                        ? null
                        : () async {
                            await onTapConfirm?.call();
                            if (Get.isDialogOpen ?? false) {
                              Get.back();
                            }
                          },
                    child: isLoading
                        ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(),
                          )
                        : Text(
                            labelConfirm ?? 'label.yes'.tr,
                            style: GicTextStyle.h6
                                .copyWith(color: GicColors.white),
                          ),
                  );
                }).expanded(),
              ],
            ).padding(horizontal: 6),
          ],
        ).padding(all: 8),
      );
    },
  );
}

/// Use either [bodyText] or [bodyWidget]
/// if use both, [bodyWidget] will be preferred
/// The accept is on the left and reject/close is on the right
Future<void> showConfirmationReversedDialog({
  required String title,
  Rx<bool>? isLoadingConfirm,
  String? bodyText,
  Widget? bodyWidget,
  VoidFutureCallBack? onTapConfirm,
  bool barrierDismissible = true,
  String? labelConfirm,
  String? labelReject,
}) async {
  // yang boleh cuman bodyText atau bodyWidget
  assert((bodyText == null) != (bodyWidget == null));

  isLoadingConfirm ??= false.obs;

  await Get.generalDialog(
    barrierLabel: 'close dialog',
    barrierDismissible: barrierDismissible,
    pageBuilder: (_, __, ___) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.close,
              color: GicColors.black3,
              size: 24,
            )
                .ripple()
                .gestures(onTap: () => Get.back())
                .alignment(Alignment.topRight),
            Text(
              title,
              textAlign: TextAlign.center,
              style: GicTextStyle.h6Bold,
            ),
            const SizedBox(height: 12),
            bodyWidget ?? Text(bodyText ?? '', style: GicTextStyle.body5),
            const SizedBox(height: 28),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Obx(
                  () {
                    final isLoading = isLoadingConfirm?.value ?? false;
                    return OutlinedButton(
                      onPressed: isLoading
                          ? null
                          : () async {
                              await onTapConfirm?.call();
                              if (Get.isDialogOpen ?? false) {
                                Get.back();
                              }
                            },
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(
                          color:
                              isLoading ? GicColors.black5 : GicColors.orange1,
                        ),
                      ),
                      child: isLoading
                          ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(),
                            )
                          : Text(
                              labelConfirm ?? 'label.yes'.tr,
                              style: GicTextStyle.h6
                                  .copyWith(color: GicColors.orange1),
                            ),
                    );
                  },
                ).expanded(),
                const SizedBox(width: 24),
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: GicColors.orange1,
                    side: const BorderSide(color: GicColors.orange1),
                  ),
                  onPressed: () => Get.back(),
                  child: Text(
                    labelReject ?? 'label.no'.tr,
                    style: GicTextStyle.h6.copyWith(color: Colors.white),
                  ),
                ).expanded(),
              ],
            ).padding(horizontal: 6),
          ],
        ).padding(all: 8),
      );
    },
  );
}

/// Show image preview with fullscreen dialog.
/// To go back just use `Get.back()`.
Future<void> showImagePreview(String imageUri) async {
  final emptyImage = SvgPicture.asset(
    Assets.lIconlyImage,
    width: 64,
    height: 64,
    colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
  );

  late Widget imageWidget;

  if (imageUri.isURL) {
    imageWidget = DefaultImageNetwork(
      imageUrl: imageUri,
      fit: BoxFit.contain,
      errorWidget: emptyImage,
      placeholder: const CircularProgressIndicator(),
    );
  } else {
    imageWidget = emptyImage;

    if (File(imageUri).existsSync()) {
      imageWidget = DefaultImageFile(file: File(imageUri));
    }
  }

  await Get.dialog(
    imageWidget.center().padding(all: 24),
    barrierDismissible: true,
  );
}

/// Show bottom sheet with card and move indicator
/// It's wrapped with column and [columnChildren] will be array spread
Future<void> showBottomSheetCard(List<Widget> columnChildren) async {
  await Get.bottomSheet(
    Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const BottomSheetIndicator(),
        ...columnChildren,
      ],
    ).safeArea(top: false),
    ignoreSafeArea: false,
    backgroundColor: GicColors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
    ),
  );
}

/// show select image input source bottom sheet card
Future<void> showSelectImageOptionBottomSheetCard({
  Function(String?)? onResult,
}) async {
  Future<String?> picker(ImageSource source) async {
    final picker = ImagePicker();
    final photo = await picker.pickImage(source: source);
    return photo?.path;
  }

  Widget item(String iconPath, String title, {VoidCallback? onTap}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SvgPicture.asset(
          iconPath,
          colorFilter: const ColorFilter.mode(GicColors.orange1, BlendMode.srcIn),
        ),
        SizedBox(width: 8.w),
        Text(
          title,
          style: GicTextStyle.h5.copyWith(color: GicColors.orange1),
        ),
      ],
    ).height(48.r).ripple().gestures(onTap: onTap);
  }

  await showBottomSheetCard([
    item(
      Assets.lIconlyCamera,
      'Camera'.tr,
      onTap: () async {
        final result = await picker(ImageSource.camera);
        onResult?.call(result);

        if (Get.isOverlaysOpen) {
          Get.back(); // close card
        }
      },
    ),
    item(
      Assets.lIconlyImage,
      'Gallery'.tr,
      onTap: () async {
        final result = await picker(ImageSource.gallery);
        onResult?.call(result);

        if (Get.isOverlaysOpen) {
          Get.back(); // close card
        }
      },
    ),
    SizedBox(height: 8.h),
  ]);
}

/// show input keyboard that have decimal(.) input
Future<void> openInputCurrencyKeyboard({
  required TextEditingController controller,
}) async {
  if (Get.isBottomSheetOpen ?? false) {
    Get.back();
    await Future.delayed(const Duration(milliseconds: 500));
  }

  await Get.bottomSheet(
    Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 4, width: 30)
            .decorated(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(4),
            )
            .padding(top: 8, bottom: 16),
        KeyboardDecimalInput(controller: controller),
      ],
    ),
    barrierColor: Colors.transparent,
    backgroundColor: Colors.white,
    elevation: 18,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(Dimens.bottomSheetTopRadius),
      ),
    ),
  );
}
