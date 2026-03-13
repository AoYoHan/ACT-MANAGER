import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/schedule.dart';
import '../repositories/schedule_repository.dart';
import 'supabase_provider.dart';

final scheduleRepositoryProvider = Provider<ScheduleRepository>((ref) {
  final client = ref.watch(supabaseClientProvider);
  return ScheduleRepository(client);
});

class ScheduleListNotifier extends AsyncNotifier<List<Schedule>> {
  @override
  Future<List<Schedule>> build() async {
    return ref.watch(scheduleRepositoryProvider).getSchedules();
  }

  Future<Schedule?> addSchedule(Schedule schedule) async {
    state = const AsyncValue.loading();
    Schedule? result;
    state = await AsyncValue.guard(() async {
      result = await ref.read(scheduleRepositoryProvider).createSchedule(schedule);
      return ref.read(scheduleRepositoryProvider).getSchedules();
    });
    return result;
  }

  Future<Schedule?> updateSchedule(Schedule schedule) async {
    state = const AsyncValue.loading();
    Schedule? result;
    state = await AsyncValue.guard(() async {
      result = await ref.read(scheduleRepositoryProvider).updateSchedule(schedule);
      return ref.read(scheduleRepositoryProvider).getSchedules();
    });
    return result;
  }

  Future<void> deleteSchedule(String id) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(scheduleRepositoryProvider).deleteSchedule(id);
      return ref.read(scheduleRepositoryProvider).getSchedules();
    });
  }
}

final scheduleListProvider =
    AsyncNotifierProvider<ScheduleListNotifier, List<Schedule>>(
  ScheduleListNotifier.new,
);
