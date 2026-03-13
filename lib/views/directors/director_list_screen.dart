import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/director_provider.dart';
import 'director_edit_dialog.dart';
import 'package:url_launcher/url_launcher.dart';

class DirectorListScreen extends ConsumerWidget {
  const DirectorListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filteredDirectorsAsync = ref.watch(filteredDirectorListProvider);
    final sortOrder = ref.watch(directorSortOrderProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('디렉터 목록'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 40,
                    child: TextField(
                      onChanged: (value) => ref.read(directorSearchQueryProvider.notifier).state = value,
                      decoration: InputDecoration(
                        hintText: '이름 검색...',
                        prefixIcon: const Icon(Icons.search, size: 20),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(vertical: 0),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  height: 40,
                  child: DropdownButton<DirectorSortOrder>(
                    value: sortOrder,
                    underline: const SizedBox(),
                    onChanged: (value) => ref.read(directorSortOrderProvider.notifier).state = value!,
                    items: const [
                      DropdownMenuItem(value: DirectorSortOrder.name, child: Text('이름순', style: TextStyle(fontSize: 13))),
                      DropdownMenuItem(value: DirectorSortOrder.collaboration, child: Text('협업도순', style: TextStyle(fontSize: 13))),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: filteredDirectorsAsync.when(
        data: (directors) => RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(directorListProvider);
            await ref.read(directorListProvider.future);
          },
          child: directors.isEmpty 
            ? const Center(child: Text('검색 결과가 없습니다.'))
            : ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: directors.length,
              itemBuilder: (context, index) {
                final item = directors[index];
                final director = item.director;
                final level = item.level;

                return Dismissible(
                  key: Key(director.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    color: Colors.red,
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) {
                    ref.read(directorListProvider.notifier).deleteDirector(director.id);
                  },
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                      child: Text(director.name[0]),
                    ),
                    title: Row(
                      children: [
                        Text(director.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(width: 8),
                        _buildCollaborationIcon(level),
                      ],
                    ),
                    subtitle: Text(director.affiliation ?? "소속 없음"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.phone_outlined, size: 20),
                          onPressed: () async {
                             if (director.contact != null) {
                                final Uri url = Uri(scheme: 'tel', path: director.contact);
                                if (await canLaunchUrl(url)) {
                                    await launchUrl(url);
                                }
                             }
                          },
                        ),
                        IconButton(
                            icon: const Icon(Icons.edit_outlined, size: 20),
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (context) => DirectorEditDialog(director: director),
                              );
                            },
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('오류: $err')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => const DirectorEditDialog(),
          );
        },
        child: const Icon(Icons.person_add),
      ),
    );
  }

  Widget _buildCollaborationIcon(int level) {
    IconData iconData;
    Color color;

    switch (level) {
      case 1:
        iconData = Icons.sentiment_very_dissatisfied;
        color = Colors.red;
        break;
      case 2:
        iconData = Icons.sentiment_dissatisfied;
        color = Colors.orange;
        break;
      case 3:
        iconData = Icons.sentiment_neutral;
        color = Colors.amber;
        break;
      case 4:
        iconData = Icons.sentiment_satisfied;
        color = Colors.lightGreen;
        break;
      case 5:
        iconData = Icons.sentiment_very_satisfied;
        color = Colors.green;
        break;
      default:
        iconData = Icons.sentiment_neutral;
        color = Colors.grey;
    }

    return Tooltip(
      message: '협업도: $level단계',
      child: Icon(iconData, color: color, size: 20),
    );
  }
}
