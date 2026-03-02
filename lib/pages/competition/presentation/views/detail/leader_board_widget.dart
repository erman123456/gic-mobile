import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/constants.dart';
import 'package:gic_mobile/pages/competition/domain/entity/competition_participant_entity.dart';
import 'package:gic_mobile/shared/widget/default_image_network.dart';
import 'package:styled_widget/styled_widget.dart';

import 'image_position.dart';

class LeaderBoardWidget extends StatelessWidget {
  final List<CompetitionParticipantEntity> dataValue;

  const LeaderBoardWidget({required this.dataValue, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return [
      Text(
        'competition.leaderboard'.tr,
        style: GicTextStyle.h6,
      ),
      _topThree().padding(vertical: 16),
      _leaderBoardList(),
    ].toColumn(crossAxisAlignment: CrossAxisAlignment.start);
  }

  Widget _topThree() {
    final firstThree =
        dataValue.where((element) => element.position <= 3).toList();

    final widgetList = List.generate(3, (index) {
      if (index > (firstThree.length - 1)) {
        return const SizedBox();
      }
      final e = firstThree[index];
      return ImagePosition(
        imagePath: e.profileImage,
        position: e.position,
        nickname: e.nickname,
        categoryName: e.competitionCategory?.name ?? '-',
        roi: e.finalRoi,
        borderColor: _colorBasedOnPosition(e.position),
      );
    });

    // swap pos 1 and 2
    widgetList.insert(1, widgetList.removeAt(0));

    return Table(
      columnWidths: const <int, TableColumnWidth>{
        1: FixedColumnWidth(150),
      },
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: [
        TableRow(
          children: [
            ...widgetList,
          ],
        ),
      ],
    );
  }

  Widget _leaderBoardList() {
    final fourthAndOtherPosition =
        dataValue.where((element) => element.position >= 4).toList();

    return ListView.builder(
      itemCount: fourthAndOtherPosition.length,
      physics: const ClampingScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) {
        final currItem = fourthAndOtherPosition[index];
        return __leaderBoardItem(
          position: currItem.position,
          image: currItem.profileImage,
          body: currItem.nickname,
          amount: currItem.finalRoi,
          description: currItem.competitionCategory?.name ?? '',
          isOpen: true,
        ).padding(left: 5, vertical: 5);
      },
    );
  }

  Widget __leaderBoardItem({
    required int position,
    required String image,
    required String body,
    required String amount,
    required String description,
    required bool isOpen,
  }) {
    return [
      Text(
        '$position',
        style: GicTextStyle.h6,
      ).width(24).padding(right: 10),
      DefaultImageNetwork(imageUrl: image, width: 32, height: 32,).clipOval(),
      [
        AutoSizeText(
          body,
          style: GicTextStyle.h5,
        ),
        AutoSizeText(
          description,
          style: GicTextStyle.body5,
        ),
      ]
          .toColumn(crossAxisAlignment: CrossAxisAlignment.start)
          .padding(left: 10, right: 60)
          .expanded(),
      AutoSizeText(
        amount,
        style: GicTextStyle.h5.copyWith(color: GicColors.green),
      ).padding(right: 8),
    ].toRow().padding(vertical: 8);
  }

  Color _colorBasedOnPosition(int position) {
    switch (position) {
      case 1:
        return GicColors.yellow;
      case 2:
        return GicColors.black5;
      case 3:
        return GicColors.orange3;
      default:
        return GicColors.black5;
    }
  }
}
