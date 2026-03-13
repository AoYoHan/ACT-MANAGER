import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/schedule.dart';

class ScheduleRepository {
  final SupabaseClient _client;

  ScheduleRepository(this._client);

  Future<List<Schedule>> getSchedules({DateTime? start, DateTime? end}) async {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) return [];

    var query = _client.from('schedules').select().eq('user_id', userId);
    
    if (start != null) {
      query = query.gte('start_at', start.toIso8601String());
    }
    if (end != null) {
      query = query.lte('start_at', end.toIso8601String());
    }

    final response = await query.order('start_at', ascending: true);
    return (response as List).map((json) => Schedule.fromJson(json)).toList();
  }

  Future<Schedule?> createSchedule(Schedule schedule) async {
    final json = schedule.toJson();
    json.remove('id');
    json.remove('created_at');
    json.remove('modify_at');
    final response = await _client.from('schedules').insert(json).select().single();
    return Schedule.fromJson(response);
  }

  Future<Schedule?> updateSchedule(Schedule schedule) async {
    final json = schedule.toJson();
    json.remove('created_at');
    json.remove('modify_at');
    final response = await _client
        .from('schedules')
        .update(json)
        .eq('id', schedule.id)
        .select()
        .single();
    return Schedule.fromJson(response);
  }

  Future<void> deleteSchedule(String id) async {
    await _client.from('schedules').delete().eq('id', id);
  }
}
