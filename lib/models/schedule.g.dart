// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedule.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Schedule _$ScheduleFromJson(Map<String, dynamic> json) => _Schedule(
  id: json['id'] as String,
  userId: json['user_id'] as String,
  title: json['title'] as String,
  startAt: DateTime.parse(json['start_at'] as String),
  endAt: DateTime.parse(json['end_at'] as String),
  mediaCategory: json['media_category'] as String?,
  customMediaCategory: json['custom_media_category'] as String?,
  role: json['role'] as String?,
  episode: json['episode'] as String?,
  workName: json['work_name'] as String?,
  location: json['location'] as String?,
  departure: json['departure'] as String?,
  arrival: json['arrival'] as String?,
  distance: (json['distance'] as num?)?.toDouble(),
  durationMinutes: (json['duration_minutes'] as num?)?.toInt(),
  content: json['content'] as String?,
  color: json['color'] as String?,
  directorId: json['director_id'] as String?,
  shootingAmount: (json['shooting_amount'] as num?)?.toInt(),
  isPaid: json['is_paid'] as bool?,
  hasNotification: json['has_notification'] as bool? ?? false,
  reminderMinutes: (json['reminder_minutes'] as num?)?.toInt() ?? 60,
  pdfUrl: json['pdf_url'] as String?,
  createdAt:
      json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
  modifyAt:
      json['modify_at'] == null
          ? null
          : DateTime.parse(json['modify_at'] as String),
);

Map<String, dynamic> _$ScheduleToJson(_Schedule instance) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.userId,
  'title': instance.title,
  'start_at': instance.startAt.toIso8601String(),
  'end_at': instance.endAt.toIso8601String(),
  'media_category': instance.mediaCategory,
  'custom_media_category': instance.customMediaCategory,
  'role': instance.role,
  'episode': instance.episode,
  'work_name': instance.workName,
  'location': instance.location,
  'departure': instance.departure,
  'arrival': instance.arrival,
  'distance': instance.distance,
  'duration_minutes': instance.durationMinutes,
  'content': instance.content,
  'color': instance.color,
  'director_id': instance.directorId,
  'shooting_amount': instance.shootingAmount,
  'is_paid': instance.isPaid,
  'has_notification': instance.hasNotification,
  'reminder_minutes': instance.reminderMinutes,
  'pdf_url': instance.pdfUrl,
  'created_at': instance.createdAt?.toIso8601String(),
  'modify_at': instance.modifyAt?.toIso8601String(),
};
