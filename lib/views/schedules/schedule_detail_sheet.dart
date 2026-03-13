import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../models/schedule.dart';
import '../../models/director.dart';
import '../../providers/director_provider.dart';
import '../../providers/schedule_provider.dart';
import 'schedule_edit_screen.dart';
import 'package:url_launcher/url_launcher.dart';

class ScheduleDetailSheet extends ConsumerWidget {
  final Schedule schedule;
  const ScheduleDetailSheet({super.key, required this.schedule});

  void _openMap(String location) async {
    final query = Uri.encodeComponent(location);
    // Naver Map App Scheme
    final appUrl = Uri.parse("nmap://search?query=$query&appname=com.example.schedule_manager");
    // Naver Map Web Fallback
    final webUrl = Uri.parse("https://m.map.naver.com/search2/search.naver?query=$query");

    try {
      if (await canLaunchUrl(appUrl)) {
        await launchUrl(appUrl, mode: LaunchMode.externalApplication);
      } else {
        await launchUrl(webUrl, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      // Final fallback to web if something goes wrong
      if (await canLaunchUrl(webUrl)) {
        await launchUrl(webUrl, mode: LaunchMode.externalApplication);
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final directorAsync = ref.watch(directorListProvider);
    Director? director;
    if (schedule.directorId != null) {
      directorAsync.whenData((list) {
        director = list.firstWhere((d) => d.id == schedule.directorId, orElse: () => throw Exception());
      });
    }

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                schedule.title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ScheduleEditScreen(schedule: schedule)),
                      );
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    onPressed: () async {
                      final confirmed = await showDialog<bool>(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('삭제'),
                          content: const Text('정말 삭제하시겠습니까?'),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('취소')),
                            ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('삭제')),
                          ],
                        ),
                      );
                      if (confirmed == true) {
                        await ref.read(scheduleListProvider.notifier).deleteSchedule(schedule.id);
                        if (context.mounted) Navigator.pop(context);
                      }
                    },
                  ),
                ],
              ),
            ],
          ),
          if (schedule.workName != null || schedule.mediaCategory != null || schedule.role != null || schedule.episode != null) ...[
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (schedule.workName != null && schedule.workName!.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text('작품: ${schedule.workName}', style: const TextStyle(fontWeight: FontWeight.w500)),
                        ),
                      if (schedule.role != null && schedule.role!.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text('역할: ${schedule.role}'),
                        ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (schedule.mediaCategory != null)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text('매체: ${schedule.mediaCategory == '기타' ? (schedule.customMediaCategory ?? '기타') : schedule.mediaCategory}'),
                        ),
                      if (schedule.episode != null && schedule.episode!.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text('회차: ${schedule.episode}'),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ],
          if (schedule.shootingAmount != null) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Text(
                  '촬영 금액: ${NumberFormat.currency(locale: 'ko_KR', symbol: '₩', decimalDigits: 0).format(schedule.shootingAmount)}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: (schedule.isPaid ?? false) ? Colors.green.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    (schedule.isPaid ?? false) ? '수령 완료' : '미수령',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: (schedule.isPaid ?? false) ? Colors.green : Colors.orange,
                    ),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 16),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.access_time),
            title: Text('${schedule.startAt.hour}:${schedule.startAt.minute.toString().padLeft(2, '0')} - ${schedule.endAt.hour}:${schedule.endAt.minute.toString().padLeft(2, '0')}'),
            subtitle: Text('${schedule.startAt.year}-${schedule.startAt.month}-${schedule.startAt.day}'),
          ),
          if (schedule.location != null && schedule.location!.isNotEmpty)
            ListTile(
              leading: const Icon(Icons.location_on),
              title: Text(schedule.location!),
              trailing: const Icon(Icons.map_outlined),
              onTap: () => _openMap(schedule.location!),
            ),
          if (schedule.departure != null || schedule.arrival != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  if (schedule.departure != null) Expanded(child: Text('출발: ${schedule.departure}')),
                  if (schedule.arrival != null) Expanded(child: Text('도착: ${schedule.arrival}')),
                ],
              ),
            ),
          const SizedBox(height: 16),
          if (director != null) ...[
            const Text('연결된 디렉터', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Card(
              elevation: 0,
              color: Theme.of(context).colorScheme.primaryContainer.withOpacity(0.2),
              child: ListTile(
                title: Text(director!.name),
                subtitle: Text('${director!.affiliation ?? "소속 없음"} | ${director!.contact ?? "연락처 없음"}'),
                trailing: const Icon(Icons.phone),
                onTap: () async {
                   if (director!.contact != null) {
                      final Uri url = Uri(scheme: 'tel', path: director!.contact);
                      if (await canLaunchUrl(url)) await launchUrl(url);
                   }
                },
              ),
            ),
          ],
          if (schedule.content != null && schedule.content!.isNotEmpty) ...[
            const SizedBox(height: 16),
            const Text('메모', style: TextStyle(fontWeight: FontWeight.bold)),
            Text(schedule.content!),
          ],
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
