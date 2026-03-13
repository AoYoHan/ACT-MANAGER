import 'package:freezed_annotation/freezed_annotation.dart';

part 'schedule.freezed.dart';
part 'schedule.g.dart';

@freezed
abstract class Schedule with _$Schedule {
  const factory Schedule({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    required String title,
    @JsonKey(name: 'start_at') required DateTime startAt,
    @JsonKey(name: 'end_at') required DateTime endAt,
    @JsonKey(name: 'media_category') String? mediaCategory,
    @JsonKey(name: 'custom_media_category') String? customMediaCategory,
    String? role,
    String? episode,
    @JsonKey(name: 'work_name') String? workName,
    String? location,
    String? departure,
    String? arrival,
    double? distance,
    @JsonKey(name: 'duration_minutes') int? durationMinutes,
    String? content,
    String? color,
    @JsonKey(name: 'director_id') String? directorId,
    @JsonKey(name: 'shooting_amount') int? shootingAmount,
    @JsonKey(name: 'is_paid') bool? isPaid,
    @JsonKey(name: 'has_notification') @Default(false) bool hasNotification,
    @JsonKey(name: 'reminder_minutes') @Default(60) int reminderMinutes,
    @JsonKey(name: 'pdf_url') String? pdfUrl,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'modify_at') DateTime? modifyAt,
  }) = _Schedule;

  factory Schedule.fromJson(Map<String, dynamic> json) => _$ScheduleFromJson(json);
}
