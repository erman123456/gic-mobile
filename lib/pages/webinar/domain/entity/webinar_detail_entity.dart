import 'package:json_annotation/json_annotation.dart';

part 'webinar_detail_entity.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class WebinarDetailEntity {
  final int id;
  final String title;
  final String description;
  final String image;
  final String venue;
  final bool isRegistered;
  final bool isExpired;

  final List<WebinarSpeakerEntity> webinarSpeakers;
  final List<WebinarDateEntity> webinarDates;

  WebinarDetailEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.image,
    required this.venue,
    required this.isRegistered,
    required this.isExpired,
    required this.webinarSpeakers,
    required this.webinarDates,
  });

  factory WebinarDetailEntity.fromJson(Map<String, dynamic> json) {
    return _$WebinarDetailEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$WebinarDetailEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class WebinarSpeakerEntity {
  final int webinarId;
  final String name;
  final String position;

  WebinarSpeakerEntity({
    required this.webinarId,
    required this.name,
    required this.position,
  });

  factory WebinarSpeakerEntity.fromJson(Map<String, dynamic> json) {
    return _$WebinarSpeakerEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$WebinarSpeakerEntityToJson(this);
}

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class WebinarDateEntity {
  final int webinarId;
  final DateTime startDate;
  final DateTime endDate;

  WebinarDateEntity({
    required this.webinarId,
    required this.startDate,
    required this.endDate,
  });

  factory WebinarDateEntity.fromJson(Map<String, dynamic> json) {
    return _$WebinarDateEntityFromJson(json);
  }

  Map<String, dynamic> toJson() => _$WebinarDateEntityToJson(this);
}
