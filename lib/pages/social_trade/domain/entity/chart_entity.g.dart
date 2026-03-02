// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chart_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChartEntity _$ChartEntityFromJson(Map<String, dynamic> json) => ChartEntity(
      max: json['max'] as num,
      chartData: (json['chart_data'] as List<dynamic>)
          .map((e) => ChartData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ChartEntityToJson(ChartEntity instance) =>
    <String, dynamic>{
      'max': instance.max,
      'chart_data': instance.chartData.map((e) => e.toJson()).toList(),
    };

ChartData _$ChartDataFromJson(Map<String, dynamic> json) => ChartData(
      label: json['label'] as String,
      gain: json['gain'] as num,
    );

Map<String, dynamic> _$ChartDataToJson(ChartData instance) => <String, dynamic>{
      'label': instance.label,
      'gain': instance.gain,
    };
