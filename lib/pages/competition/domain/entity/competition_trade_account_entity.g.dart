// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'competition_trade_account_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompetitionTradeAccountEntity _$CompetitionTradeAccountEntityFromJson(
        Map<String, dynamic> json) =>
    CompetitionTradeAccountEntity(
      image: json['image'] as String,
      accountType: json['account_type'] as String,
      accountNumber: json['account_number'] as int,
      equity: (json['equity'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$CompetitionTradeAccountEntityToJson(
        CompetitionTradeAccountEntity instance) =>
    <String, dynamic>{
      'image': instance.image,
      'account_type': instance.accountType,
      'account_number': instance.accountNumber,
      'equity': instance.equity,
    };
