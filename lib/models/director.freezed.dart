// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'director.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Director {

 String get id; String get name;@JsonKey(name: 'user_id') String get userId; String? get contact; String? get email; String? get affiliation;@JsonKey(name: 'collaboration_level') int? get collaborationLevel;@JsonKey(name: 'created_at') DateTime? get createdAt;@JsonKey(name: 'modify_at') DateTime? get modifyAt;
/// Create a copy of Director
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DirectorCopyWith<Director> get copyWith => _$DirectorCopyWithImpl<Director>(this as Director, _$identity);

  /// Serializes this Director to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Director&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.contact, contact) || other.contact == contact)&&(identical(other.email, email) || other.email == email)&&(identical(other.affiliation, affiliation) || other.affiliation == affiliation)&&(identical(other.collaborationLevel, collaborationLevel) || other.collaborationLevel == collaborationLevel)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.modifyAt, modifyAt) || other.modifyAt == modifyAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,userId,contact,email,affiliation,collaborationLevel,createdAt,modifyAt);

@override
String toString() {
  return 'Director(id: $id, name: $name, userId: $userId, contact: $contact, email: $email, affiliation: $affiliation, collaborationLevel: $collaborationLevel, createdAt: $createdAt, modifyAt: $modifyAt)';
}


}

/// @nodoc
abstract mixin class $DirectorCopyWith<$Res>  {
  factory $DirectorCopyWith(Director value, $Res Function(Director) _then) = _$DirectorCopyWithImpl;
@useResult
$Res call({
 String id, String name,@JsonKey(name: 'user_id') String userId, String? contact, String? email, String? affiliation,@JsonKey(name: 'collaboration_level') int? collaborationLevel,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'modify_at') DateTime? modifyAt
});




}
/// @nodoc
class _$DirectorCopyWithImpl<$Res>
    implements $DirectorCopyWith<$Res> {
  _$DirectorCopyWithImpl(this._self, this._then);

  final Director _self;
  final $Res Function(Director) _then;

/// Create a copy of Director
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? userId = null,Object? contact = freezed,Object? email = freezed,Object? affiliation = freezed,Object? collaborationLevel = freezed,Object? createdAt = freezed,Object? modifyAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,contact: freezed == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,affiliation: freezed == affiliation ? _self.affiliation : affiliation // ignore: cast_nullable_to_non_nullable
as String?,collaborationLevel: freezed == collaborationLevel ? _self.collaborationLevel : collaborationLevel // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,modifyAt: freezed == modifyAt ? _self.modifyAt : modifyAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Director].
extension DirectorPatterns on Director {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Director value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Director() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Director value)  $default,){
final _that = this;
switch (_that) {
case _Director():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Director value)?  $default,){
final _that = this;
switch (_that) {
case _Director() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'user_id')  String userId,  String? contact,  String? email,  String? affiliation, @JsonKey(name: 'collaboration_level')  int? collaborationLevel, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'modify_at')  DateTime? modifyAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Director() when $default != null:
return $default(_that.id,_that.name,_that.userId,_that.contact,_that.email,_that.affiliation,_that.collaborationLevel,_that.createdAt,_that.modifyAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'user_id')  String userId,  String? contact,  String? email,  String? affiliation, @JsonKey(name: 'collaboration_level')  int? collaborationLevel, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'modify_at')  DateTime? modifyAt)  $default,) {final _that = this;
switch (_that) {
case _Director():
return $default(_that.id,_that.name,_that.userId,_that.contact,_that.email,_that.affiliation,_that.collaborationLevel,_that.createdAt,_that.modifyAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @JsonKey(name: 'user_id')  String userId,  String? contact,  String? email,  String? affiliation, @JsonKey(name: 'collaboration_level')  int? collaborationLevel, @JsonKey(name: 'created_at')  DateTime? createdAt, @JsonKey(name: 'modify_at')  DateTime? modifyAt)?  $default,) {final _that = this;
switch (_that) {
case _Director() when $default != null:
return $default(_that.id,_that.name,_that.userId,_that.contact,_that.email,_that.affiliation,_that.collaborationLevel,_that.createdAt,_that.modifyAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Director implements Director {
  const _Director({required this.id, required this.name, @JsonKey(name: 'user_id') required this.userId, this.contact, this.email, this.affiliation, @JsonKey(name: 'collaboration_level') this.collaborationLevel, @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'modify_at') this.modifyAt});
  factory _Director.fromJson(Map<String, dynamic> json) => _$DirectorFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey(name: 'user_id') final  String userId;
@override final  String? contact;
@override final  String? email;
@override final  String? affiliation;
@override@JsonKey(name: 'collaboration_level') final  int? collaborationLevel;
@override@JsonKey(name: 'created_at') final  DateTime? createdAt;
@override@JsonKey(name: 'modify_at') final  DateTime? modifyAt;

/// Create a copy of Director
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DirectorCopyWith<_Director> get copyWith => __$DirectorCopyWithImpl<_Director>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DirectorToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Director&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.contact, contact) || other.contact == contact)&&(identical(other.email, email) || other.email == email)&&(identical(other.affiliation, affiliation) || other.affiliation == affiliation)&&(identical(other.collaborationLevel, collaborationLevel) || other.collaborationLevel == collaborationLevel)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.modifyAt, modifyAt) || other.modifyAt == modifyAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,userId,contact,email,affiliation,collaborationLevel,createdAt,modifyAt);

@override
String toString() {
  return 'Director(id: $id, name: $name, userId: $userId, contact: $contact, email: $email, affiliation: $affiliation, collaborationLevel: $collaborationLevel, createdAt: $createdAt, modifyAt: $modifyAt)';
}


}

/// @nodoc
abstract mixin class _$DirectorCopyWith<$Res> implements $DirectorCopyWith<$Res> {
  factory _$DirectorCopyWith(_Director value, $Res Function(_Director) _then) = __$DirectorCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@JsonKey(name: 'user_id') String userId, String? contact, String? email, String? affiliation,@JsonKey(name: 'collaboration_level') int? collaborationLevel,@JsonKey(name: 'created_at') DateTime? createdAt,@JsonKey(name: 'modify_at') DateTime? modifyAt
});




}
/// @nodoc
class __$DirectorCopyWithImpl<$Res>
    implements _$DirectorCopyWith<$Res> {
  __$DirectorCopyWithImpl(this._self, this._then);

  final _Director _self;
  final $Res Function(_Director) _then;

/// Create a copy of Director
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? userId = null,Object? contact = freezed,Object? email = freezed,Object? affiliation = freezed,Object? collaborationLevel = freezed,Object? createdAt = freezed,Object? modifyAt = freezed,}) {
  return _then(_Director(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,contact: freezed == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,affiliation: freezed == affiliation ? _self.affiliation : affiliation // ignore: cast_nullable_to_non_nullable
as String?,collaborationLevel: freezed == collaborationLevel ? _self.collaborationLevel : collaborationLevel // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,modifyAt: freezed == modifyAt ? _self.modifyAt : modifyAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
