import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/director.dart';

class DirectorRepository {
  final SupabaseClient _client;

  DirectorRepository(this._client);

  Future<List<Director>> getDirectors() async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) return [];

    final response = await _client
        .from('directors')
        .select()
        .eq('user_id', userId)
        .order('name', ascending: true);
    
    return (response as List).map((json) => Director.fromJson(json)).toList();
  }

  Future<void> createDirector(Director director) async {
    final json = director.toJson();
    json.remove('id'); // ID is gen_random_uuid()
    json.remove('created_at');
    json.remove('modify_at');
    await _client.from('directors').insert(json);
  }

  Future<void> updateDirector(Director director) async {
    final json = director.toJson();
    json.remove('created_at');
    json.remove('modify_at');
    await _client
        .from('directors')
        .update(json)
        .eq('id', director.id);
  }

  Future<void> deleteDirector(String id) async {
    await _client.from('directors').delete().eq('id', id);
  }
}
