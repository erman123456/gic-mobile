import 'package:gic_mobile/pages/social_trade/domain/entity/chart_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'master_list_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class MasterListEntity {
  final List<MasterListItemEntity> records;

  MasterListEntity({required this.records});

  factory MasterListEntity.fromJson(Map<String, dynamic> json) {
    return _$MasterListEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MasterListEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class MasterListItemEntity {
  final num id;
  final num memberId;
  final String accountNumber;
  final num followerCharge;
  final String name;
  final String serverName;
  final String image;
  final num follower;
  final String gain;
  final num maxdrawdown;
  final ChartEntity chartDaily;
  final ChartEntity monthlyChart;

  MasterListItemEntity({
    required this.id,
    required this.memberId,
    required this.accountNumber,
    required this.followerCharge,
    required this.name,
    required this.gain,
    required this.serverName,
    required this.image,
    required this.follower,
    required this.maxdrawdown,
    required this.chartDaily,
    required this.monthlyChart,
  });

  factory MasterListItemEntity.fromJson(Map<String, dynamic> json) {
    return _$MasterListItemEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$MasterListItemEntityToJson(this);
}
