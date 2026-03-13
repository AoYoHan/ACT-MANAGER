import 'package:freezed_annotation/freezed_annotation.dart';

part 'director.freezed.dart';
part 'director.g.dart';

@freezed
abstract class Director with _$Director {
  const factory Director({
    required String id,
    required String name,
    @JsonKey(name: 'user_id') required String userId,
    String? contact,
    String? email,
    String? affiliation,
    @JsonKey(name: 'collaboration_level') int? collaborationLevel,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'modify_at') DateTime? modifyAt,
  }) = _Director;

  factory Director.fromJson(Map<String, dynamic> json) => _$DirectorFromJson(json);
}
