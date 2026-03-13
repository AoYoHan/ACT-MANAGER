import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/director.dart';
import '../repositories/director_repository.dart';
import 'supabase_provider.dart';
import 'schedule_provider.dart';

enum DirectorSortOrder { name, collaboration }

final directorRepositoryProvider = Provider<DirectorRepository>((ref) {
  final client = ref.watch(supabaseClientProvider);
  return DirectorRepository(client);
});

class DirectorListNotifier extends AsyncNotifier<List<Director>> {
  @override
  Future<List<Director>> build() async {
    return ref.watch(directorRepositoryProvider).getDirectors();
  }

  Future<void> addDirector(Director director) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(directorRepositoryProvider).createDirector(director);
      return ref.read(directorRepositoryProvider).getDirectors();
    });
  }

  Future<void> updateDirector(Director director) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(directorRepositoryProvider).updateDirector(director);
      return ref.read(directorRepositoryProvider).getDirectors();
    });
  }

  Future<void> deleteDirector(String id) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(directorRepositoryProvider).deleteDirector(id);
      return ref.read(directorRepositoryProvider).getDirectors();
    });
  }
}

final directorListProvider =
    AsyncNotifierProvider<DirectorListNotifier, List<Director>>(
  DirectorListNotifier.new,
);

final directorSearchQueryProvider = StateProvider<String>((ref) => '');
final directorSortOrderProvider = StateProvider<DirectorSortOrder>((ref) => DirectorSortOrder.name);

final filteredDirectorListProvider = Provider<AsyncValue<List<({Director director, int level})>>>((ref) {
  final directorsAsync = ref.watch(directorListProvider);
  final schedulesAsync = ref.watch(scheduleListProvider);
  final search = ref.watch(directorSearchQueryProvider);
  final sort = ref.watch(directorSortOrderProvider);

  return directorsAsync.when(
    data: (directors) {
      return schedulesAsync.when(
        data: (schedules) {
          final list = directors.where((d) => d.name.toLowerCase().contains(search.toLowerCase())).map((d) {
            int level;
            if (d.collaborationLevel != null) {
              level = d.collaborationLevel!;
            } else {
              final count = schedules.where((s) => s.directorId == d.id).length;
              if (count == 0) {
                level = 1;
              } else if (count <= 2) {
                level = 2;
              } else if (count <= 5) {
                level = 3;
              } else if (count <= 9) {
                level = 4;
              } else {
                level = 5;
              }
            }
            return (director: d, level: level);
          }).toList();

          if (sort == DirectorSortOrder.name) {
            list.sort((a, b) => a.director.name.compareTo(b.director.name));
          } else {
            list.sort((a, b) => b.level.compareTo(a.level));
          }

          return AsyncValue.data(list);
        },
        loading: () => const AsyncValue.loading(),
        error: (e, s) => AsyncValue.error(e, s),
      );
    },
    loading: () => const AsyncValue.loading(),
    error: (e, s) => AsyncValue.error(e, s),
  );
});
