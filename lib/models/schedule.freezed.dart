// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'schedule.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Schedule {

 String get id;@JsonKey(name: 'user_id') String get userId; String get title;@JsonKey(name: 'start_at') DateTime get startAt;@JsonKey(name: 'end_at') DateTime get endAt;@JsonKey(name: 'media_category') String? get mediaCategory;@JsonKey(name: 'custom_media_category') String? get customMediaCategory; String? get role; String? get episode;@JsonKey(name: 'work_name') String? get workName; String? get location; String? get departure; String? get arrival; double? get distance;@JsonKey(name: 'duration_minutes') int? get durationMinutes; String? get content; String? get color;@JsonKey(name: 'director_id') String? get directorId;@JsonKey(name: 'shooting_amount') int? get shootingAmount;@JsonKey(name: 'is_paid') bool? get isPaid;@JsonKey(name: 'has_notification') bool get hasNotification;@JsonKey(name: 'reminder_minutes') int get reminderMinutes;@JsonKey(name: 'pdf_url') String? get pdfUrl;@JsonKey(name: 'created_at') DateTime? get createdAt;@JsonKey(name: 'modify_at') DateTime? get modifyAt;
/// Create a copy of Schedule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScheduleCopyWith<Schedule> get copyWith => _$ScheduleCopyWithImpl<Schedule>(this as Schedule, _$identity);

  /// Serializes this Schedule to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Schedule&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.title, title) || other.title == title)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.mediaCategory, mediaCategory) || other.mediaCategory == mediaCategory)&&(identical(other.customMediaCategory, customMediaCategory) || other.customMediaCategory == customMediaCategory)&&(identical(other.role, role) || other.role == role)&&(identical(other.episode, episode) || other.episode == episode)&&(identical(other.workName, workName) || other.workName == workName)&&(identical(other.location, location) || other.location == location)&&(identical(other.departure, departure) || other.departure == departure)&&(identical(other.arrival, arrival) || other.arrival == arrival)&&(identical(other.distance, distance) || other.distance == distance)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.content, content) || other.content == content)&&(identical(other.color, color) || other.color == color)&&(identical(other.directorId, directorId) || other.directorId == directorId)&&(identical(other.shootingAmount, shootingAmount) || other.shootingAmount == shootingAmount)&&(identical(other.isPaid, isPaid) || other.isPaid == isPaid)&&(identical(other.hasNotification, hasNotification) || other.hasNotification == hasNotification)&&(identical(other.reminderMinutes, reminderMinutes) || other.reminderMinutes == reminderMinutes)&&(identical(other.pdfUrl, pdfUrl) || other.pdfUrl == pdfUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.modifyAt, modifyAt) || other.modifyAt == modifyAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,userId,title,startAt,endAt,mediaCategory,customMediaCategory,role,episode,workName,location,departure,arrival,distance,durationMinutes,content,color,directorId,shootingAmount,isPaid,hasNotification,reminderMinutes,pdfUrl,createdAt,modifyAt]);

@override
String toString() {
  return 'Schedule(id: $id, userId: $userId, title: $title, startAt: $startAt, endAt: $endAt, mediaCategory: $mediaCategory, customMediaCategory: $customMediaCategory, role: $role, episode: $episode, workName: $workName, location: $location, departure: $departure, arrival: $arrival, distance: $distance, durationMinutes: $durationMinutes, content: $content, color: $color, directorId: $directorId, shootingAmount: $shootingAmount, isPaid: $isPaid, hasNotification: $hasNotification, reminderMinutes: $reminderMinutes, pdfUrl: $pdfUrl, createdAt: $createdAt, modifyAt: $modifyAt)';
}


}

/// @nodoc
abstract mixin class $ScheduleCopyWith<$Res>  {
  factory $ScheduleCopyWith(Schedule value, $Res Function(Schedule) _then) = _$ScheduleCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId, String title,@JsonKey(name: 'start_at') DateTime startAt,@JsonKey(name: 'end_at') DateTime endAt,@JsonKey(name: 'media_category') String? mediaCategory,@JsonKey(name: 'custom_media_category') String? customMediaCategory, String? role, String? episode,@JsonKey(name: 'work_name') String? workName, String? location, String? departure, String? arrival, double? distance,@JsonKey(name: 'duration_minutes') int? durationMinutes, String? content, String? color,@JsonKey(name: 'director_id') String? directorId,@JsonKey(name: 'shooting_amount') int? shootingAmount,@JsonKey(name: 'is_paid') bool? isPaid,@JsonKey(name: 'has_notification') bool hasNotification,@JsonKey(name: 'reminder_minutes') int reminderMinutes,@JsonKey(name: 'pdf_url') String? pdfUrl,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'modify_at') DateTime? modifyAt
});




}
/// @nodoc
class _$ScheduleCopyWithImpl<$Res>
    implements $ScheduleCopyWith<$Res> {
  _$ScheduleCopyWithImpl(this._self, this._then);

  final Schedule _self;
  final $Res Function(Schedule) _then;

/// Create a copy of Schedule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? title = null,Object? startAt = null,Object? endAt = null,Object? mediaCategory = freezed,Object? customMediaCategory = freezed,Object? role = freezed,Object? episode = freezed,Object? workName = freezed,Object? location = freezed,Object? departure = freezed,Object? arrival = freezed,Object? distance = freezed,Object? durationMinutes = freezed,Object? content = freezed,Object? color = freezed,Object? directorId = freezed,Object? shootingAmount = freezed,Object? isPaid = freezed,Object? hasNotification = null,Object? reminderMinutes = null,Object? pdfUrl = freezed,Object? createdAt = freezed,Object? modifyAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime,mediaCategory: freezed == mediaCategory ? _self.mediaCategory : mediaCategory // ignore: cast_nullable_to_non_nullable
as String?,customMediaCategory: freezed == customMediaCategory ? _self.customMediaCategory : customMediaCategory // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,episode: freezed == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as String?,workName: freezed == workName ? _self.workName : workName // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,departure: freezed == departure ? _self.departure : departure // ignore: cast_nullable_to_non_nullable
as String?,arrival: freezed == arrival ? _self.arrival : arrival // ignore: cast_nullable_to_non_nullable
as String?,distance: freezed == distance ? _self.distance : distance // ignore: cast_nullable_to_non_nullable
as double?,durationMinutes: freezed == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,directorId: freezed == directorId ? _self.directorId : directorId // ignore: cast_nullable_to_non_nullable
as String?,shootingAmount: freezed == shootingAmount ? _self.shootingAmount : shootingAmount // ignore: cast_nullable_to_non_nullable
as int?,isPaid: freezed == isPaid ? _self.isPaid : isPaid // ignore: cast_nullable_to_non_nullable
as bool?,hasNotification: null == hasNotification ? _self.hasNotification : hasNotification // ignore: cast_nullable_to_non_nullable
as bool,reminderMinutes: null == reminderMinutes ? _self.reminderMinutes : reminderMinutes // ignore: cast_nullable_to_non_nullable
as int,pdfUrl: freezed == pdfUrl ? _self.pdfUrl : pdfUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,modifyAt: freezed == modifyAt ? _self.modifyAt : modifyAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Schedule].
extension SchedulePatterns on Schedule {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Schedule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Schedule() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Schedule value)  $default,){
final _that = this;
switch (_that) {
case _Schedule():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Schedule value)?  $default,){
final _that = this;
switch (_that) {
case _Schedule() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId,  String title, @JsonKey(name: 'start_at')  DateTime startAt, @JsonKey(name: 'end_at')  DateTime endAt, @JsonKey(name: 'media_category')  String? mediaCategory, @JsonKey(name: 'custom_media_category')  String? customMediaCategory,  String? role,  String? episode, @JsonKey(name: 'work_name')  String? workName,  String? location,  String? departure,  String? arrival,  double? distance, @JsonKey(name: 'duration_minutes')  int? durationMinutes,  String? content,  String? color, @JsonKey(name: 'director_id')  String? directorId, @JsonKey(name: 'shooting_amount')  int? shootingAmount, @JsonKey(name: 'is_paid')  bool? isPaid, @JsonKey(name: 'has_notification')  bool hasNotification, @JsonKey(name: 'reminder_minutes')  int reminderMinutes, @JsonKey(name: 'pdf_url')  String? pdfUrl, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'modify_at')  DateTime? modifyAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Schedule() when $default != null:
return $default(_that.id,_that.userId,_that.title,_that.startAt,_that.endAt,_that.mediaCategory,_that.customMediaCategory,_that.role,_that.episode,_that.workName,_that.location,_that.departure,_that.arrival,_that.distance,_that.durationMinutes,_that.content,_that.color,_that.directorId,_that.shootingAmount,_that.isPaid,_that.hasNotification,_that.reminderMinutes,_that.pdfUrl,_that.createdAt,_that.modifyAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId,  String title, @JsonKey(name: 'start_at')  DateTime startAt, @JsonKey(name: 'end_at')  DateTime endAt, @JsonKey(name: 'media_category')  String? mediaCategory, @JsonKey(name: 'custom_media_category')  String? customMediaCategory,  String? role,  String? episode, @JsonKey(name: 'work_name')  String? workName,  String? location,  String? departure,  String? arrival,  double? distance, @JsonKey(name: 'duration_minutes')  int? durationMinutes,  String? content,  String? color, @JsonKey(name: 'director_id')  String? directorId, @JsonKey(name: 'shooting_amount')  int? shootingAmount, @JsonKey(name: 'is_paid')  bool? isPaid, @JsonKey(name: 'has_notification')  bool hasNotification, @JsonKey(name: 'reminder_minutes')  int reminderMinutes, @JsonKey(name: 'pdf_url')  String? pdfUrl, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'modify_at')  DateTime? modifyAt)  $default,) {final _that = this;
switch (_that) {
case _Schedule():
return $default(_that.id,_that.userId,_that.title,_that.startAt,_that.endAt,_that.mediaCategory,_that.customMediaCategory,_that.role,_that.episode,_that.workName,_that.location,_that.departure,_that.arrival,_that.distance,_that.durationMinutes,_that.content,_that.color,_that.directorId,_that.shootingAmount,_that.isPaid,_that.hasNotification,_that.reminderMinutes,_that.pdfUrl,_that.createdAt,_that.modifyAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'user_id')  String userId,  String title, @JsonKey(name: 'start_at')  DateTime startAt, @JsonKey(name: 'end_at')  DateTime endAt, @JsonKey(name: 'media_category')  String? mediaCategory, @JsonKey(name: 'custom_media_category')  String? customMediaCategory,  String? role,  String? episode, @JsonKey(name: 'work_name')  String? workName,  String? location,  String? departure,  String? arrival,  double? distance, @JsonKey(name: 'duration_minutes')  int? durationMinutes,  String? content,  String? color, @JsonKey(name: 'director_id')  String? directorId, @JsonKey(name: 'shooting_amount')  int? shootingAmount, @JsonKey(name: 'is_paid')  bool? isPaid, @JsonKey(name: 'has_notification')  bool hasNotification, @JsonKey(name: 'reminder_minutes')  int reminderMinutes, @JsonKey(name: 'pdf_url')  String? pdfUrl, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'modify_at')  DateTime? modifyAt)?  $default,) {final _that = this;
switch (_that) {
case _Schedule() when $default != null:
return $default(_that.id,_that.userId,_that.title,_that.startAt,_that.endAt,_that.mediaCategory,_that.customMediaCategory,_that.role,_that.episode,_that.workName,_that.location,_that.departure,_that.arrival,_that.distance,_that.durationMinutes,_that.content,_that.color,_that.directorId,_that.shootingAmount,_that.isPaid,_that.hasNotification,_that.reminderMinutes,_that.pdfUrl,_that.createdAt,_that.modifyAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Schedule implements Schedule {
  const _Schedule({required this.id, @JsonKey(name: 'user_id') required this.userId, required this.title, @JsonKey(name: 'start_at') required this.startAt, @JsonKey(name: 'end_at') required this.endAt, @JsonKey(name: 'media_category') this.mediaCategory, @JsonKey(name: 'custom_media_category') this.customMediaCategory, this.role, this.episode, @JsonKey(name: 'work_name') this.workName, this.location, this.departure, this.arrival, this.distance, @JsonKey(name: 'duration_minutes') this.durationMinutes, this.content, this.color, @JsonKey(name: 'director_id') this.directorId, @JsonKey(name: 'shooting_amount') this.shootingAmount, @JsonKey(name: 'is_paid') this.isPaid, @JsonKey(name: 'has_notification') this.hasNotification = false, @JsonKey(name: 'reminder_minutes') this.reminderMinutes = 60, @JsonKey(name: 'pdf_url') this.pdfUrl, @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'modify_at') this.modifyAt});
  factory _Schedule.fromJson(Map<String, dynamic> json) => _$ScheduleFromJson(json);

@override final  String id;
@override@JsonKey(name: 'user_id') final  String userId;
@override final  String title;
@override@JsonKey(name: 'start_at') final  DateTime startAt;
@override@JsonKey(name: 'end_at') final  DateTime endAt;
@override@JsonKey(name: 'media_category') final  String? mediaCategory;
@override@JsonKey(name: 'custom_media_category') final  String? customMediaCategory;
@override final  String? role;
@override final  String? episode;
@override@JsonKey(name: 'work_name') final  String? workName;
@override final  String? location;
@override final  String? departure;
@override final  String? arrival;
@override final  double? distance;
@override@JsonKey(name: 'duration_minutes') final  int? durationMinutes;
@override final  String? content;
@override final  String? color;
@override@JsonKey(name: 'director_id') final  String? directorId;
@override@JsonKey(name: 'shooting_amount') final  int? shootingAmount;
@override@JsonKey(name: 'is_paid') final  bool? isPaid;
@override@JsonKey(name: 'has_notification') final  bool hasNotification;
@override@JsonKey(name: 'reminder_minutes') final  int reminderMinutes;
@override@JsonKey(name: 'pdf_url') final  String? pdfUrl;
@override@JsonKey(name: 'created_at') final  DateTime? createdAt;
@override@JsonKey(name: 'modify_at') final  DateTime? modifyAt;

/// Create a copy of Schedule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScheduleCopyWith<_Schedule> get copyWith => __$ScheduleCopyWithImpl<_Schedule>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ScheduleToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Schedule&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.title, title) || other.title == title)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.mediaCategory, mediaCategory) || other.mediaCategory == mediaCategory)&&(identical(other.customMediaCategory, customMediaCategory) || other.customMediaCategory == customMediaCategory)&&(identical(other.role, role) || other.role == role)&&(identical(other.episode, episode) || other.episode == episode)&&(identical(other.workName, workName) || other.workName == workName)&&(identical(other.location, location) || other.location == location)&&(identical(other.departure, departure) || other.departure == departure)&&(identical(other.arrival, arrival) || other.arrival == arrival)&&(identical(other.distance, distance) || other.distance == distance)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.content, content) || other.content == content)&&(identical(other.color, color) || other.color == color)&&(identical(other.directorId, directorId) || other.directorId == directorId)&&(identical(other.shootingAmount, shootingAmount) || other.shootingAmount == shootingAmount)&&(identical(other.isPaid, isPaid) || other.isPaid == isPaid)&&(identical(other.hasNotification, hasNotification) || other.hasNotification == hasNotification)&&(identical(other.reminderMinutes, reminderMinutes) || other.reminderMinutes == reminderMinutes)&&(identical(other.pdfUrl, pdfUrl) || other.pdfUrl == pdfUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.modifyAt, modifyAt) || other.modifyAt == modifyAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,userId,title,startAt,endAt,mediaCategory,customMediaCategory,role,episode,workName,location,departure,arrival,distance,durationMinutes,content,color,directorId,shootingAmount,isPaid,hasNotification,reminderMinutes,pdfUrl,createdAt,modifyAt]);

@override
String toString() {
  return 'Schedule(id: $id, userId: $userId, title: $title, startAt: $startAt, endAt: $endAt, mediaCategory: $mediaCategory, customMediaCategory: $customMediaCategory, role: $role, episode: $episode, workName: $workName, location: $location, departure: $departure, arrival: $arrival, distance: $distance, durationMinutes: $durationMinutes, content: $content, color: $color, directorId: $directorId, shootingAmount: $shootingAmount, isPaid: $isPaid, hasNotification: $hasNotification, reminderMinutes: $reminderMinutes, pdfUrl: $pdfUrl, createdAt: $createdAt, modifyAt: $modifyAt)';
}


}

/// @nodoc
abstract mixin class _$ScheduleCopyWith<$Res> implements $ScheduleCopyWith<$Res> {
  factory _$ScheduleCopyWith(_Schedule value, $Res Function(_Schedule) _then) = __$ScheduleCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId, String title,@JsonKey(name: 'start_at') DateTime startAt,@JsonKey(name: 'end_at') DateTime endAt,@JsonKey(name: 'media_category') String? mediaCategory,@JsonKey(name: 'custom_media_category') String? customMediaCategory, String? role, String? episode,@JsonKey(name: 'work_name') String? workName, String? location, String? departure, String? arrival, double? distance,@JsonKey(name: 'duration_minutes') int? durationMinutes, String? content, String? color,@JsonKey(name: 'director_id') String? directorId,@JsonKey(name: 'shooting_amount') int? shootingAmount,@JsonKey(name: 'is_paid') bool? isPaid,@JsonKey(name: 'has_notification') bool hasNotification,@JsonKey(name: 'reminder_minutes') int reminderMinutes,@JsonKey(name: 'pdf_url') String? pdfUrl,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'modify_at') DateTime? modifyAt
});




}
/// @nodoc
class __$ScheduleCopyWithImpl<$Res>
    implements _$ScheduleCopyWith<$Res> {
  __$ScheduleCopyWithImpl(this._self, this._then);

  final _Schedule _self;
  final $Res Function(_Schedule) _then;

/// Create a copy of Schedule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? title = null,Object? startAt = null,Object? endAt = null,Object? mediaCategory = freezed,Object? customMediaCategory = freezed,Object? role = freezed,Object? episode = freezed,Object? workName = freezed,Object? location = freezed,Object? departure = freezed,Object? arrival = freezed,Object? distance = freezed,Object? durationMinutes = freezed,Object? content = freezed,Object? color = freezed,Object? directorId = freezed,Object? shootingAmount = freezed,Object? isPaid = freezed,Object? hasNotification = null,Object? reminderMinutes = null,Object? pdfUrl = freezed,Object? createdAt = freezed,Object? modifyAt = freezed,}) {
  return _then(_Schedule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as DateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as DateTime,mediaCategory: freezed == mediaCategory ? _self.mediaCategory : mediaCategory // ignore: cast_nullable_to_non_nullable
as String?,customMediaCategory: freezed == customMediaCategory ? _self.customMediaCategory : customMediaCategory // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,episode: freezed == episode ? _self.episode : episode // ignore: cast_nullable_to_non_nullable
as String?,workName: freezed == workName ? _self.workName : workName // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,departure: freezed == departure ? _self.departure : departure // ignore: cast_nullable_to_non_nullable
as String?,arrival: freezed == arrival ? _self.arrival : arrival // ignore: cast_nullable_to_non_nullable
as String?,distance: freezed == distance ? _self.distance : distance // ignore: cast_nullable_to_non_nullable
as double?,durationMinutes: freezed == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,directorId: freezed == directorId ? _self.directorId : directorId // ignore: cast_nullable_to_non_nullable
as String?,shootingAmount: freezed == shootingAmount ? _self.shootingAmount : shootingAmount // ignore: cast_nullable_to_non_nullable
as int?,isPaid: freezed == isPaid ? _self.isPaid : isPaid // ignore: cast_nullable_to_non_nullable
as bool?,hasNotification: null == hasNotification ? _self.hasNotification : hasNotification // ignore: cast_nullable_to_non_nullable
as bool,reminderMinutes: null == reminderMinutes ? _self.reminderMinutes : reminderMinutes // ignore: cast_nullable_to_non_nullable
as int,pdfUrl: freezed == pdfUrl ? _self.pdfUrl : pdfUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,modifyAt: freezed == modifyAt ? _self.modifyAt : modifyAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
