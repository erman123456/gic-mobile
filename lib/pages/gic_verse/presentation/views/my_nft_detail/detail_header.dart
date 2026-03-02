import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/gic_verse/domain/entity/my_nft_entity.dart';
import 'package:gic_mobile/pages/gic_verse/presentation/views/_components/button_with_icon_small.dart';
import 'package:gic_mobile/routes/route_group/gic_verse_routes.dart';
import 'package:gic_mobile/shared/utils.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:gic_mobile/shared/widget/utils.dart';
import 'package:styled_widget/styled_widget.dart';

class DetailHeader extends StatelessWidget {
  final MyNftEntity data;

  final bool showTransferButton;

  const DetailHeader({
    Key? key,
    required this.data,
    this.showTransferButton = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        DefaultImageNetwork(
          imageUrl: data.image,
          width: 92,
          height: 92,
        ).clipRRect(all: 8).gestures(onTap: () => showImagePreview(data.image)),
        const SizedBox(width: 8),
        Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(data.name, style: GicTextStyle.h5),
            Text(data.batch.name, style: GicTextStyle.medium10),
            const SizedBox(height: 16),
            Visibility(
              visible: data.rarity.name.isNotEmpty,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DefaultImageNetwork(
                    imageUrl: data.rarity.image,
                    width: 18,
                    height: 18,
                  ),
                  const SizedBox(width: 4),
                  Text(data.rarity.name, style: GicTextStyle.label),
                ],
              ),
            ),
            const SizedBox(height: 4),
            ButtonWithIconSmall(
              label: 'Download NFT',
              svgAsset: Assets.lIconlyDownload,
              onTap: () => Utils.openUrl(data.image),
            ),
            const SizedBox(height: 4),
            ButtonWithIconSmall(
              label: 'Share NFT',
              svgAsset: Assets.share,
              onTap: () => Utils.shareFileFromUrlCache(data.image),
            ),
            const SizedBox(height: 8),
            Visibility(
              visible: Platform.isAndroid,
              child: ButtonWithIconSmall(
                label: 'Transfer NFT',
                svgAsset: Assets.lIconlySwap,
                onTap: () => GicVerseRoutes.goToTransferNft(
                  idMyNft: data.id.toString(),
                ),
              ),
            ),
          ],
        ).expanded(),
      ],
    );
  }
}
