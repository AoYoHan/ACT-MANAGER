import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../models/schedule.dart';
import '../../providers/schedule_provider.dart';
import '../../providers/director_provider.dart';
import '../../models/director.dart';
import '../../providers/navigation_provider.dart';

class SettlementScreen extends ConsumerStatefulWidget {
  const SettlementScreen({super.key});

  @override
  ConsumerState<SettlementScreen> createState() => _SettlementScreenState();
}

class _SettlementScreenState extends ConsumerState<SettlementScreen> {
  DateTime _selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final scheduleAsync = ref.watch(scheduleListProvider);
    final directorAsync = ref.watch(directorListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('결산 리포트'),
      ),
      body: Column(
        children: [
          _buildMonthSelector(),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                ref.invalidate(scheduleListProvider);
                ref.invalidate(directorListProvider);
                await Future.wait([
                  ref.read(scheduleListProvider.future),
                  ref.read(directorListProvider.future),
                ]);
              },
              child: scheduleAsync.when(
                data: (schedules) => directorAsync.when(
                  data: (directors) => _buildContent(context, schedules, directors),
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (err, _) => Center(child: Text('디렉터 로드 오류: $err')),
                ),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (err, _) => Center(child: Text('일정 로드 오류: $err')),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMonthSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      color: Theme.of(context).colorScheme.surface,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left),
            onPressed: () {
              setState(() {
                _selectedDate = DateTime(_selectedDate.year, _selectedDate.month - 1);
              });
            },
          ),
          const SizedBox(width: 16),
          Text(
            DateFormat('yyyy년 MM월').format(_selectedDate),
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(width: 16),
          IconButton(
            icon: const Icon(Icons.chevron_right),
            onPressed: () {
              setState(() {
                _selectedDate = DateTime(_selectedDate.year, _selectedDate.month + 1);
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context, List<Schedule> schedules, List<Director> directors) {
    // Filter schedules for the selected year and month
    final monthSchedules = schedules.where((s) => 
      s.startAt.year == _selectedDate.year && 
      s.startAt.month == _selectedDate.month
    ).toList();

    // Filter schedules for the selected year (for yearly accumulative total)
    final yearSchedules = schedules.where((s) => s.startAt.year == _selectedDate.year).toList();

    final yearlyTotal = yearSchedules
        .where((s) => s.isPaid ?? false)
        .fold<int>(0, (sum, s) => sum + (s.shootingAmount ?? 0));

    final monthlyTotal = monthSchedules
        .where((s) => s.isPaid ?? false)
        .fold<int>(0, (sum, s) => sum + (s.shootingAmount ?? 0));

    final totalPending = monthSchedules
        .where((s) => !(s.isPaid ?? false))
        .fold<int>(0, (sum, s) => sum + (s.shootingAmount ?? 0));

    // Aggregate by Director using monthSchedules
    final Map<String, List<Schedule>> directorData = {};
    for (var schedule in monthSchedules) {
      if (schedule.directorId != null) {
        final director = directors.firstWhere(
          (d) => d.id == schedule.directorId, 
          orElse: () => Director(id: 'unknown', name: '알 수 없음', userId: '')
        );
        if (!directorData.containsKey(director.name)) {
          directorData[director.name] = [];
        }
        directorData[director.name]!.add(schedule);
      }
    }

    final currencyFormat = NumberFormat.currency(locale: 'ko_KR', symbol: '₩', decimalDigits: 0);
    final monthString = DateFormat('yyyy년 MM월').format(_selectedDate);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildSummaryCard(context, currencyFormat, monthlyTotal, yearlyTotal, totalPending),
        const SizedBox(height: 32),
        _buildSectionTitle(context, '$monthString 디렉터별 결산 내역'),
        if (directorData.isEmpty)
          const Center(child: Padding(padding: EdgeInsets.all(20), child: Text('해당 월에 등록된 결산 정보가 없습니다.')))
        else
          ...directorData.entries.map((entry) {
            final totalAmount = entry.value.fold<int>(0, (sum, s) => sum + (s.shootingAmount ?? 0));
            return _buildDirectorSummaryCard(context, entry.key, totalAmount, entry.value, currencyFormat);
          }),
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildSummaryCard(BuildContext context, NumberFormat format, int monthly, int yearly, int pending) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: Theme.of(context).colorScheme.primary, width: 2),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
             const Text('해당 월 요약', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
             const SizedBox(height: 8),
             _buildSummaryRow('조회 월 수령액', format.format(monthly), fontSize: 20, color: Theme.of(context).colorScheme.primary),
            const Divider(height: 24),
            _buildSummaryRow('${_selectedDate.year}년 누적 (수령)', format.format(yearly), fontSize: 24, fontWeight: FontWeight.bold),
            const Divider(height: 32),
            _buildSummaryRow('조회 월 미수령액', format.format(pending), fontSize: 18, fontWeight: FontWeight.w600, color: Colors.orange),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {double fontSize = 16, FontWeight? fontWeight, Color? color}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 16)),
        Text(value, style: TextStyle(fontSize: fontSize, fontWeight: fontWeight, color: color)),
      ],
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildDirectorSummaryCard(BuildContext context, String directorName, int totalAmount, List<Schedule> works, NumberFormat format) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.1)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: const CircleAvatar(child: Icon(Icons.person)),
        title: Text(directorName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        subtitle: Text('${works.length}회 촬영'),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(format.format(totalAmount), style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.primary, fontSize: 16)),
            const Icon(Icons.chevron_right, size: 20, color: Colors.grey),
          ],
        ),
        onTap: () => _showWorkDetails(context, directorName, works, format),
      ),
    );
  }

  void _showWorkDetails(BuildContext context, String directorName, List<Schedule> works, NumberFormat format) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2))),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  const Icon(Icons.movie_filter_outlined, size: 28),
                  const SizedBox(width: 12),
                  Text('$directorName 상세 내역', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: works.length,
                separatorBuilder: (context, index) => const Divider(height: 24),
                itemBuilder: (context, index) {
                  final work = works[index];
                  return InkWell(
                    onTap: () {
                      // Jump to Home tab (index 0)
                      ref.read(selectedTabProvider.notifier).state = 0;
                      // Focus on the work date
                      ref.read(calendarFocusedDateProvider.notifier).state = work.startAt;
                      ref.read(calendarSelectedDateProvider.notifier).state = work.startAt;
                      // Close bottom sheet
                      Navigator.pop(context);
                    },
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(4)),
                          child: Text(DateFormat('MM.dd').format(work.startAt), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(work.workName ?? work.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                              if (work.location != null && work.location!.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(top: 4),
                                  child: Text(work.location!, style: TextStyle(color: Colors.grey[600], fontSize: 13)),
                                ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(format.format(work.shootingAmount ?? 0), style: const TextStyle(fontWeight: FontWeight.w600)),
                            Text(
                              (work.isPaid ?? false) ? '수령' : '미수령',
                              style: TextStyle(fontSize: 11, color: (work.isPaid ?? false) ? Colors.green : Colors.orange),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
