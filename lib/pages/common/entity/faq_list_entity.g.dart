// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'faq_list_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FaqListEntity _$FaqListEntityFromJson(Map<String, dynamic> json) =>
    FaqListEntity(
      faqId: json['faq_id'] as int,
      title: json['title'] as String,
      body: json['body'] as String,
    );

Map<String, dynamic> _$FaqListEntityToJson(FaqListEntity instance) =>
    <String, dynamic>{
      'faq_id': instance.faqId,
      'title': instance.title,
      'body': instance.body,
    };
