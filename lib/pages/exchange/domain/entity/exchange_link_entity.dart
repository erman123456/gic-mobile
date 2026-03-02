import 'package:json_annotation/json_annotation.dart';

part 'exchange_link_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class ExchangeLinkEntity {
  final String primadaxHomepageUrl;
  final String primadaxTradingUrl;

  ExchangeLinkEntity({
    required this.primadaxHomepageUrl,
    required this.primadaxTradingUrl,
  });

  factory ExchangeLinkEntity.fromJson(Map<String, dynamic> json) {
    return _$ExchangeLinkEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ExchangeLinkEntityToJson(this);
}
