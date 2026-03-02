import 'package:json_annotation/json_annotation.dart';

part 'voucher_p2p_fail_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class VoucherP2pFailEntity {
  final List<String>? totalLot;
  final List<String>? voucherCode;

  VoucherP2pFailEntity({
    required this.totalLot,
    required this.voucherCode,
  });

  factory VoucherP2pFailEntity.fromJson(Map<String, dynamic> json) {
    return _$VoucherP2pFailEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$VoucherP2pFailEntityToJson(this);
}
