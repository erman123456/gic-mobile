import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:gic_mobile/pages/common/entity/item_entity.dart';
import 'package:gic_mobile/pages/signal/domain/entity/provider_detail_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'post_entity.g.dart';

@CopyWith()
@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class PostEntityItem {
  final int id;
  final ProviderDetailEntity? signalProvider;
  final String signalTitle;
  final String signalBody;
  final String signalImageThumbnail;
  final DateTime createdAt;
  final DateTime updatedAt;
  final ItemEntity signalPair;
  final ItemEntity signalType;
  final double signalOpenPosition;
  final double signalTakeProfit;
  final double signalStopLoss;
  final bool isCanEdit;
  final bool isLiked;
  final int totalLikes;
  final int totalComments;
  final int totalShares;
  final int totalExecuted;

  PostEntityItem({
    required this.id,
    this.signalProvider,
    required this.signalTitle,
    required this.signalBody,
    required this.signalImageThumbnail,
    required this.createdAt,
    required this.updatedAt,
    required this.signalPair,
    required this.signalType,
    required this.signalOpenPosition,
    required this.signalTakeProfit,
    required this.signalStopLoss,
    required this.isCanEdit,
    required this.isLiked,
    required this.totalLikes,
    required this.totalComments,
    required this.totalShares,
    required this.totalExecuted,
  });

  factory PostEntityItem.fromJson(Map<String, dynamic> json) {
    return _$PostEntityItemFromJson(json);
  }

  Map<String, dynamic> toJson() => _$PostEntityItemToJson(this);
}
