// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_history_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WalletHistoryEntity _$WalletHistoryEntityFromJson(Map<String, dynamic> json) =>
    WalletHistoryEntity(
      id: json['id'] as int,
      amount: json['amount'] as String,
      amountType: json['amount_type'] as String,
      status: json['status'] as int,
      dateTime: DateTime.parse(json['date'] as String),
      statusValue: json['status_value'] as String,
      action: json['action'] as String,
      description: json['description'] as String,
    );

Map<String, dynamic> _$WalletHistoryEntityToJson(
        WalletHistoryEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'amount': instance.amount,
      'amount_type': instance.amountType,
      'status': instance.status,
      'date': instance.dateTime.toIso8601String(),
      'status_value': instance.statusValue,
      'action': instance.action,
      'description': instance.description,
    };
