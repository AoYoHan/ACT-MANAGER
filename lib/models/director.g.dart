// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'director.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Director _$DirectorFromJson(Map<String, dynamic> json) => _Director(
  id: json['id'] as String,
  name: json['name'] as String,
  userId: json['user_id'] as String,
  contact: json['contact'] as String?,
  email: json['email'] as String?,
  affiliation: json['affiliation'] as String?,
  collaborationLevel: (json['collaboration_level'] as num?)?.toInt(),
  createdAt:
      json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
  modifyAt:
      json['modify_at'] == null
          ? null
          : DateTime.parse(json['modify_at'] as String),
);

Map<String, dynamic> _$DirectorToJson(_Director instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'user_id': instance.userId,
  'contact': instance.contact,
  'email': instance.email,
  'affiliation': instance.affiliation,
  'collaboration_level': instance.collaborationLevel,
  'created_at': instance.createdAt?.toIso8601String(),
  'modify_at': instance.modifyAt?.toIso8601String(),
};
