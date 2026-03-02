import 'package:json_annotation/json_annotation.dart';

part 'option_date_filter_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class OptionDateFilterEntity {
  final int id;
  final String name;
  final String icon;

  OptionDateFilterEntity({
    required this.id,
    required this.name,
    required this.icon,
  });

  factory OptionDateFilterEntity.fromJson(Map<String, dynamic> json) {
    return _$OptionDateFilterEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$OptionDateFilterEntityToJson(this);
}
