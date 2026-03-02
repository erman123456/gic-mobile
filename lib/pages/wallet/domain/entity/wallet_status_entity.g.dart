// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_status_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WalletStatusEntity _$WalletStatusEntityFromJson(Map<String, dynamic> json) =>
    WalletStatusEntity(
      deposit: WalletStatus.fromJson(json['deposit'] as Map<String, dynamic>),
      transfer: WalletStatus.fromJson(json['transfer'] as Map<String, dynamic>),
      idrWithdraw:
          WalletStatus.fromJson(json['idr_withdraw'] as Map<String, dynamic>),
      gictWithdraw:
          WalletStatus.fromJson(json['gict_withdraw'] as Map<String, dynamic>),
      voucher: WalletStatus.fromJson(json['voucher'] as Map<String, dynamic>),
      exchange: WalletStatus.fromJson(json['exchange'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$WalletStatusEntityToJson(WalletStatusEntity instance) =>
    <String, dynamic>{
      'deposit': instance.deposit.toJson(),
      'transfer': instance.transfer.toJson(),
      'idr_withdraw': instance.idrWithdraw.toJson(),
      'gict_withdraw': instance.gictWithdraw.toJson(),
      'voucher': instance.voucher.toJson(),
      'exchange': instance.exchange.toJson(),
    };

WalletStatus _$WalletStatusFromJson(Map<String, dynamic> json) => WalletStatus(
      isDisabled: json['is_disabled'] as bool,
      message: json['message'] as String,
    );

Map<String, dynamic> _$WalletStatusToJson(WalletStatus instance) =>
    <String, dynamic>{
      'is_disabled': instance.isDisabled,
      'message': instance.message,
    };
