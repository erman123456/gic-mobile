// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voucher_p2p_fail_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VoucherP2pFailEntity _$VoucherP2pFailEntityFromJson(
        Map<String, dynamic> json) =>
    VoucherP2pFailEntity(
      totalLot: (json['total_lot'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      voucherCode: (json['voucher_code'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$VoucherP2pFailEntityToJson(
        VoucherP2pFailEntity instance) =>
    <String, dynamic>{
      'total_lot': instance.totalLot,
      'voucher_code': instance.voucherCode,
    };
