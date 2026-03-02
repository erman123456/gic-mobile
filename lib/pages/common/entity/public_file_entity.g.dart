// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'public_file_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PublicFileEntity _$PublicFileEntityFromJson(Map<String, dynamic> json) =>
    PublicFileEntity(
      promoCashbackDeposit: json['promo_cashback_deposit'] as String,
      onlineMarketPlaceTnc: json['online_market_place_tnc'] as String,
      tncSocialTrade: json['tnc_social_trade'] as String,
      tncSignal: json['tnc_signal'] as String,
      tradingRules: json['trading_rules'] as String,
      mmRules: json['mm_rules'] as String,
      tncCompetition: json['tnc_competition'] as String,
      tncIbRegistration: json['tnc_ib_registration'] as String,
      tncGicVerse: json['tnc_gic_verse'] as String,
    );

Map<String, dynamic> _$PublicFileEntityToJson(PublicFileEntity instance) =>
    <String, dynamic>{
      'promo_cashback_deposit': instance.promoCashbackDeposit,
      'online_market_place_tnc': instance.onlineMarketPlaceTnc,
      'tnc_social_trade': instance.tncSocialTrade,
      'tnc_signal': instance.tncSignal,
      'trading_rules': instance.tradingRules,
      'mm_rules': instance.mmRules,
      'tnc_competition': instance.tncCompetition,
      'tnc_ib_registration': instance.tncIbRegistration,
      'tnc_gic_verse': instance.tncGicVerse,
    };
