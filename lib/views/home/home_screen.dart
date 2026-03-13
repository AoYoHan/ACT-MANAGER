import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import '../../providers/schedule_provider.dart';
import '../../models/schedule.dart';
import '../schedules/schedule_edit_screen.dart';
import '../schedules/schedule_detail_sheet.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../providers/director_provider.dart';
import '../../models/director.dart';
import '../../providers/auth_provider.dart';
import '../../providers/navigation_provider.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  CalendarFormat _calendarFormat = CalendarFormat.month;

  @override
  void initState() {
    super.initState();
  }

  List<Schedule> _getEventsForDay(DateTime day, List<Schedule> schedules) {
    return schedules.where((event) {
      return isSameDay(event.startAt, day);
    }).toList();
  }

  void _sendEmailWithPdf(String email, String pdfUrl, String scheduleTitle) async {
    final subject = Uri.encodeComponent('[$scheduleTitle] 프로필 첨부 파일');
    final body = Uri.encodeComponent('안녕하세요.\n\n요청하신 프로필 문서를 전달드립니다.\n\n아래 링크를 클릭하여 확인해 주시기 바랍니다:\n$pdfUrl\n\n감사합니다.');
    final url = Uri.parse('mailto:$email?subject=$subject&body=$body');
    
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('메일 앱을 열 수 없습니다.')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheduleAsync = ref.watch(scheduleListProvider);
    final directorAsync = ref.watch(directorListProvider);
    final user = ref.watch(userProvider);
    final focusedDay = ref.watch(calendarFocusedDateProvider);
    final selectedDay = ref.watch(calendarSelectedDateProvider);

    final userName = user?.userMetadata?['name'] as String?;
    final titleText = userName != null && userName.isNotEmpty ? '$userName의 일정' : '나의 일정';

    return Scaffold(
      appBar: AppBar(
        title: Text(titleText),
      ),
      body: scheduleAsync.when(
        data: (schedules) => RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(scheduleListProvider);
            await ref.read(scheduleListProvider.future);
          },
          child: Column(
            children: [
              Card(
                margin: const EdgeInsets.all(12),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.1)),
                ),
                child: TableCalendar<Schedule>(
                  locale: 'ko_KR',
                  firstDay: DateTime.utc(2020, 1, 1),
                  lastDay: DateTime.utc(2030, 12, 31),
                  focusedDay: focusedDay,
                  calendarFormat: _calendarFormat,
                  headerStyle: const HeaderStyle(
                    formatButtonVisible: false,
                    titleCentered: true,
                    titleTextStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    headerPadding: EdgeInsets.symmetric(vertical: 4),
                  ),
                  rowHeight: 44,
                  daysOfWeekHeight: 24,
                  eventLoader: (day) => _getEventsForDay(day, schedules),
                  selectedDayPredicate: (day) => isSameDay(selectedDay, day),
                  onDaySelected: (newSelectedDay, newFocusedDay) {
                    if (!isSameDay(selectedDay, newSelectedDay)) {
                      ref.read(calendarSelectedDateProvider.notifier).state = newSelectedDay;
                      ref.read(calendarFocusedDateProvider.notifier).state = newFocusedDay;
                    }
                  },
                  onFormatChanged: (format) {
                    if (_calendarFormat != format) {
                      setState(() => _calendarFormat = format);
                    }
                  },
                  onPageChanged: (newFocusedDay) => ref.read(calendarFocusedDateProvider.notifier).state = newFocusedDay,
                  calendarStyle: CalendarStyle(
                    outsideDaysVisible: false,
                    markerDecoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary,
                      shape: BoxShape.circle,
                    ),
                    todayDecoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    todayTextStyle: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.bold),
                    selectedDecoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  calendarBuilders: CalendarBuilders(
                    markerBuilder: (context, date, events) {
                      if (events.isEmpty) return const SizedBox();
                      return Positioned(
                        bottom: 1,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: events.take(4).map((event) {
                            final schedule = event;
                            final color = Color(int.parse(schedule.color?.replaceAll('#', '0xFF') ?? '0xFF2196F3'));
                            return Container(
                              margin: const EdgeInsets.symmetric(horizontal: 0.5),
                              width: 6,
                              height: 6,
                              decoration: BoxDecoration(
                                color: color,
                                shape: BoxShape.circle,
                              ),
                            );
                          }).toList(),
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: _getEventsForDay(selectedDay ?? focusedDay, schedules).length + 1, // Add 1 for extra scroll room
                  itemBuilder: (context, index) {
                    if (index == _getEventsForDay(selectedDay ?? focusedDay, schedules).length) {
                       return const SizedBox(height: 80); // Bottom padding for FAB
                    }
                    final event = _getEventsForDay(selectedDay ?? focusedDay, schedules)[index];
                    final eventColor = Color(int.parse(event.color?.replaceAll('#', '0xFF') ?? '0xFF2196F3'));
                    
                    Director? director;
                    if (event.directorId != null) {
                      directorAsync.whenData((list) {
                        try {
                          director = list.firstWhere((d) => d.id == event.directorId);
                        } catch (_) {}
                      });
                    }
                    final hasPdf = event.pdfUrl != null && event.pdfUrl!.isNotEmpty;
                    final canEmail = hasPdf && director?.email != null && director!.email!.isNotEmpty;
                    
                    return Card(
                      elevation: 0,
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.1)),
                      ),
                      child: IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Container(
                              width: 8,
                              decoration: BoxDecoration(
                                color: eventColor,
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(16),
                                  bottomLeft: Radius.circular(16),
                                ),
                              ),
                            ),
                            Expanded(
                              child: InkWell(
                                onTap: () {
                                  showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    backgroundColor: Colors.transparent,
                                    builder: (context) => ScheduleDetailSheet(schedule: event),
                                  );
                                },
                                borderRadius: const BorderRadius.only(
                                  topRight: Radius.circular(16),
                                  bottomRight: Radius.circular(16),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        event.title,
                                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                      ),
                                      const SizedBox(height: 8),
                                      Wrap(
                                        spacing: 8,
                                        runSpacing: 4,
                                        crossAxisAlignment: WrapCrossAlignment.center,
                                        children: [
                                          Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(Icons.access_time, size: 14, color: Theme.of(context).colorScheme.outline),
                                              const SizedBox(width: 4),
                                              Text(
                                                '${event.startAt.hour}:${event.startAt.minute.toString().padLeft(2, '0')} - ${event.endAt.hour}:${event.endAt.minute.toString().padLeft(2, '0')}',
                                                style: TextStyle(color: Theme.of(context).colorScheme.outline, fontSize: 13),
                                              ),
                                            ],
                                          ),
                                          if (event.shootingAmount != null)
                                            Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                              decoration: BoxDecoration(
                                                color: (event.isPaid ?? false) ? Colors.green.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                              child: Text(
                                                '${NumberFormat.decimalPattern().format(event.shootingAmount)}원',
                                                style: TextStyle(
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.bold,
                                                  color: (event.isPaid ?? false) ? Colors.green : Colors.orange,
                                                ),
                                              ),
                                            ),
                                          if (event.isPaid != null)
                                            Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Icon(
                                                  (event.isPaid ?? false) ? Icons.check_circle : Icons.pending,
                                                  size: 14,
                                                  color: (event.isPaid ?? false) ? Colors.green : Colors.orange,
                                                ),
                                                const SizedBox(width: 4),
                                                Text(
                                                  (event.isPaid ?? false) ? '수령 완료' : '미수령',
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: (event.isPaid ?? false) ? Colors.green : Colors.orange,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ],
                                            ),
                                        ],
                                      ),
                                      if (director != null) ...[
                                        const SizedBox(height: 6),
                                        Row(
                                          children: [
                                            Container(
                                              width: 8,
                                              height: 8,
                                              decoration: BoxDecoration(
                                                color: eventColor,
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                            const SizedBox(width: 6),
                                            Text(
                                              director!.name,
                                              style: TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w500,
                                                color: Theme.of(context).colorScheme.onSurface,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                      if (event.location != null && event.location!.isNotEmpty) ...[
                                        const SizedBox(height: 6),
                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(top: 2),
                                              child: Icon(Icons.location_on_outlined, size: 14, color: Theme.of(context).colorScheme.outline),
                                            ),
                                            const SizedBox(width: 4),
                                            Expanded(
                                              child: Text(
                                                event.location!,
                                                style: TextStyle(color: Theme.of(context).colorScheme.outline, fontSize: 13),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            if (canEmail)
                              IconButton(
                                icon: const Icon(Icons.mail_outline, color: Colors.blueAccent),
                                tooltip: '첨부된 프로필 메일로 보내기',
                                onPressed: () {
                                  _sendEmailWithPdf(director!.email!, event.pdfUrl!, event.title);
                                },
                              ),
                            const SizedBox(width: 8),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('오류: $err')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ScheduleEditScreen(initialDate: selectedDay ?? focusedDay),
            ),
          );
        },
        child: const Icon(Icons.add_task),
      ),
    );
  }
}
