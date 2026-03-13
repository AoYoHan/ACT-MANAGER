import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:flutter/services.dart';
import '../../models/schedule.dart';
import '../../providers/schedule_provider.dart';
import '../../providers/director_provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/profile_provider.dart';
import '../../services/notification_service.dart';

class ScheduleEditScreen extends ConsumerStatefulWidget {
  final DateTime? initialDate;
  final Schedule? schedule;
  const ScheduleEditScreen({super.key, this.initialDate, this.schedule});

  @override
  ConsumerState<ScheduleEditScreen> createState() => _ScheduleEditScreenState();
}

class _ScheduleEditScreenState extends ConsumerState<ScheduleEditScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _workNameController;
  late TextEditingController _locationController;
  late TextEditingController _departureController;
  late TextEditingController _arrivalController;
  late TextEditingController _contentController;
  late TextEditingController _shootingAmountController;
  late TextEditingController _customMediaCategoryController;
  late TextEditingController _roleController;
  late TextEditingController _episodeController;
  
  late DateTime _startDate;
  late TimeOfDay _startTime;
  late DateTime _endDate;
  late TimeOfDay _endTime;
  
  String? _selectedDirectorId;
  String? _selectedPdfUrl;
  String _selectedColor = '#2196F3'; // Default blue
  String? _selectedMediaCategory;
  bool _isPaid = false;
  bool _hasNotification = false;
  int _reminderMinutes = 60; // 1 hour
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    final schedule = widget.schedule;
    _titleController = TextEditingController(text: schedule?.title);
    _workNameController = TextEditingController(text: schedule?.workName);
    _locationController = TextEditingController(text: schedule?.location);
    _departureController = TextEditingController(text: schedule?.departure);
    _arrivalController = TextEditingController(text: schedule?.arrival);
    _contentController = TextEditingController(text: schedule?.content);
    _shootingAmountController = TextEditingController(text: schedule?.shootingAmount?.toString());
    _customMediaCategoryController = TextEditingController(text: schedule?.customMediaCategory);
    _roleController = TextEditingController(text: schedule?.role);
    _episodeController = TextEditingController(text: schedule?.episode);
    
    _startDate = schedule?.startAt ?? widget.initialDate ?? DateTime.now();
    _startTime = TimeOfDay.fromDateTime(_startDate);
    
    if (schedule == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _generateDefaultTitle();
      });
    }

    _endDate = schedule?.endAt ?? _startDate.add(const Duration(hours: 1));
    _endTime = TimeOfDay.fromDateTime(_endDate);
    
    _selectedDirectorId = schedule?.directorId;
    _selectedPdfUrl = schedule?.pdfUrl;
    _selectedColor = schedule?.color ?? '#2196F3';
    _selectedMediaCategory = schedule?.mediaCategory;
    _isPaid = schedule?.isPaid ?? false;
    _hasNotification = schedule?.hasNotification ?? false;
    _reminderMinutes = schedule?.reminderMinutes ?? 60;
  }

  Future<void> _generateDefaultTitle() async {
    final now = _startDate;
    final monthStr = now.month.toString().padLeft(2, '0');
    
    final schedules = ref.read(scheduleListProvider).value ?? [];
    // DB의 일정 개수를 기반으로 번호를 매깁니다 (삭제된 요소 고려하지 않고 단순히 생성된 해당 월의 전체 레코드 개수 기반)
    // 좀 더 정교하게 하고 싶다면 '현재 월의 총 일정 개수 + 1'로 처리합니다.
    final thisMonthSchedules = schedules.where((s) => s.startAt.year == now.year && s.startAt.month == now.month).toList();
    
    // 단순 개수 기반 시퀀스 부여: 01부터 시작, 기존 개수가 N개면 N+1번째를 할당
    final sequenceNumber = thisMonthSchedules.length + 1;
    final nextSeqStr = sequenceNumber.toString().padLeft(2, '0');
    
    setState(() {
      _titleController.text = '${monthStr}_${nextSeqStr}_일정';
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _workNameController.dispose();
    _locationController.dispose();
    _departureController.dispose();
    _arrivalController.dispose();
    _contentController.dispose();
    _shootingAmountController.dispose();
    _customMediaCategoryController.dispose();
    _roleController.dispose();
    _episodeController.dispose();
    super.dispose();
  }

  void _save() async {
    if (!_formKey.currentState!.validate() || _isLoading) return;
    
    final user = ref.read(userProvider);
    if (user == null) return;

    setState(() {
      _isLoading = true;
    });

    final start = DateTime(_startDate.year, _startDate.month, _startDate.day, _startTime.hour, _startTime.minute);
    final end = DateTime(_endDate.year, _endDate.month, _endDate.day, _endTime.hour, _endTime.minute);

    final schedule = Schedule(
      id: widget.schedule?.id ?? '',
      userId: user.id,
      title: _titleController.text.trim(),
      startAt: start,
      endAt: end,
      workName: _workNameController.text.trim(),
      location: _locationController.text.trim(),
      departure: _departureController.text.trim(),
      arrival: _arrivalController.text.trim(),
      content: _contentController.text.trim(),
      color: _selectedColor,
      mediaCategory: _selectedMediaCategory,
      customMediaCategory: _selectedMediaCategory == '기타' ? _customMediaCategoryController.text.trim() : null,
      role: _roleController.text.trim(),
      episode: _episodeController.text.trim(),
      directorId: _selectedDirectorId,
      shootingAmount: int.tryParse(_shootingAmountController.text),
      isPaid: _isPaid,
      hasNotification: _hasNotification,
      reminderMinutes: _reminderMinutes,
      pdfUrl: _selectedPdfUrl,
    );

    try {
      String savedId = '';
      if (widget.schedule == null) {
        final newSchedule = await ref.read(scheduleListProvider.notifier).addSchedule(schedule);
        if (newSchedule != null) savedId = newSchedule.id;
      } else {
        await ref.read(scheduleListProvider.notifier).updateSchedule(schedule);
        savedId = schedule.id;
      }

      // Schedule notification
      if (savedId.isNotEmpty) {
        final updatedSchedule = schedule.copyWith(id: savedId);
        if (_hasNotification) {
          await NotificationService().scheduleNotification(updatedSchedule);
        } else {
          await NotificationService().cancelNotification(savedId);
        }
      }

      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('저장 실패: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final directorAsync = ref.watch(directorListProvider);
    final colors = ['#F44336', '#E91E63', '#9C27B0', '#673AB7', '#3F51B5', '#2196F3', '#03A9F4', '#00BCD4', '#009688', '#4CAF50', '#8BC34A', '#CDDC39', '#FFEB3B', '#FFC107', '#FF9800', '#FF5722'];

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surfaceContainerLowest,
      appBar: AppBar(
        title: Text(widget.schedule == null ? '일정 등록' : '일정 수정'),
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 기본 정보 섹션
              _buildSectionTitle('기본 정보'),
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.1)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _titleController,
                        decoration: const InputDecoration(
                          labelText: '일정 제목*',
                          prefixIcon: Icon(Icons.title),
                          border: InputBorder.none,
                          filled: true,
                          fillColor: Colors.transparent,
                        ),
                        validator: (v) => v == null || v.isEmpty ? '제목을 입력해주세요' : null,
                      ),
                      const Divider(),
                      DropdownButtonFormField<String>(
                        value: ['영화', '드라마', '광고', '기타'].contains(_selectedMediaCategory) ? _selectedMediaCategory : null,
                        items: const [
                          DropdownMenuItem(value: null, child: Text('매체 카테고리 선택 안함')),
                          DropdownMenuItem(value: '영화', child: Text('영화')),
                          DropdownMenuItem(value: '드라마', child: Text('드라마')),
                          DropdownMenuItem(value: '광고', child: Text('광고')),
                          DropdownMenuItem(value: '기타', child: Text('기타')),
                        ],
                        onChanged: (v) => setState(() => _selectedMediaCategory = v),
                        decoration: const InputDecoration(
                          labelText: '매체 카테고리',
                          prefixIcon: Icon(Icons.category_outlined),
                          border: InputBorder.none,
                        ),
                      ),
                      if (_selectedMediaCategory == '기타') ...[
                        const Divider(),
                        TextFormField(
                          controller: _customMediaCategoryController,
                          decoration: const InputDecoration(
                            labelText: '기타 매체명 직접 입력',
                            prefixIcon: Icon(Icons.edit_outlined),
                            border: InputBorder.none,
                          ),
                        ),
                      ],
                      const Divider(),
                      TextFormField(
                        controller: _workNameController,
                        decoration: const InputDecoration(
                          labelText: '촬영 작품명',
                          prefixIcon: Icon(Icons.movie_outlined),
                          border: InputBorder.none,
                        ),
                      ),
                      const Divider(),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _roleController,
                              decoration: const InputDecoration(
                                labelText: '역할 (선택)',
                                prefixIcon: Icon(Icons.person_outline),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                          Container(width: 1, height: 30, color: Theme.of(context).dividerColor.withOpacity(0.2)),
                          Expanded(
                            child: TextFormField(
                              controller: _episodeController,
                              decoration: const InputDecoration(
                                labelText: '회차 (선택)',
                                prefixIcon: Icon(Icons.format_list_numbered_outlined),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Divider(),
                      TextFormField(
                        controller: _shootingAmountController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: const InputDecoration(
                          labelText: '촬영 금액',
                          prefixIcon: Icon(Icons.payments_outlined),
                          suffixText: '원',
                          border: InputBorder.none,
                        ),
                      ),
                      const Divider(),
                      SwitchListTile(
                        title: const Text('금액 수령 여부', style: TextStyle(fontSize: 16)),
                        subtitle: Text(_isPaid ? '수령 완료' : '미수령'),
                        value: _isPaid,
                        onChanged: (v) => setState(() => _isPaid = v),
                        secondary: Icon(
                          _isPaid ? Icons.check_circle_outline : Icons.pending_outlined,
                          color: _isPaid ? Colors.green : Colors.orange,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // 일시 설정 섹션
              _buildSectionTitle('일시 설정'),
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.1)),
                ),
                child: Column(
                  children: [
                    _buildDateTimePickerTile(
                      icon: Icons.calendar_today,
                      label: '시작 일시',
                      dateTime: DateTime(_startDate.year, _startDate.month, _startDate.day, _startTime.hour, _startTime.minute),
                      onTap: () async {
                        final d = await showDatePicker(context: context, initialDate: _startDate, firstDate: DateTime(2020), lastDate: DateTime(2030));
                        if (d != null) {
                          final t = await showTimePicker(context: context, initialTime: _startTime);
                          if (t != null) setState(() { _startDate = d; _startTime = t; });
                        }
                      },
                    ),
                    const Divider(height: 1),
                    _buildDateTimePickerTile(
                      icon: Icons.calendar_today_outlined,
                      label: '종료 일시',
                      dateTime: DateTime(_endDate.year, _endDate.month, _endDate.day, _endTime.hour, _endTime.minute),
                      onTap: () async {
                        final d = await showDatePicker(context: context, initialDate: _endDate, firstDate: DateTime(2020), lastDate: DateTime(2030));
                        if (d != null) {
                          final t = await showTimePicker(context: context, initialTime: _endTime);
                          if (t != null) setState(() { _endDate = d; _endTime = t; });
                        }
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // 디렉터 및 태그 섹션
              _buildSectionTitle('디렉터 및 태그'),
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.1)),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      directorAsync.when(
                        data: (directors) {
                          // Safety check: ensure the selected director ID exists in the list
                          final exists = _selectedDirectorId == null || directors.any((d) => d.id == _selectedDirectorId);
                          final safeValue = exists ? _selectedDirectorId : null;
                          
                          return DropdownButtonFormField<String>(
                            value: safeValue,
                            items: [
                              const DropdownMenuItem(value: null, child: Text('디렉터 선택 안함')),
                              ...directors.map((d) => DropdownMenuItem(value: d.id, child: Text(d.name))),
                            ],
                            onChanged: (v) => setState(() => _selectedDirectorId = v),
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              prefixIcon: Icon(Icons.person_pin_outlined),
                            ),
                          );
                        },
                        loading: () => const LinearProgressIndicator(),
                        error: (_, __) => const Text('디렉터를 불러올 수 없습니다.'),
                      ),
                      const Divider(),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 8),
                        child: Text('일정 강조 색상', style: TextStyle(fontWeight: FontWeight.w500)),
                      ),
                      SizedBox(
                        height: 44,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: colors.length,
                          itemBuilder: (context, index) {
                            final colorHex = colors[index];
                            final color = Color(int.parse(colorHex.replaceAll('#', '0xFF')));
                            final isSelected = _selectedColor == colorHex;
                            return GestureDetector(
                              onTap: () => setState(() => _selectedColor = colorHex),
                              child: Container(
                                margin: const EdgeInsets.only(right: 10),
                                width: 34,
                                height: 34,
                                decoration: BoxDecoration(
                                  color: color,
                                  shape: BoxShape.circle,
                                  border: isSelected ? Border.all(color: Theme.of(context).colorScheme.primary, width: 3) : null,
                                  boxShadow: isSelected ? [BoxShadow(color: color.withOpacity(0.4), blurRadius: 8, spreadRadius: 1)] : null,
                                ),
                                child: isSelected ? const Icon(Icons.check, color: Colors.white, size: 18) : null,
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              ),
              // 알림 및 프로필 설정 섹션
              _buildSectionTitle('알림 및 프로필 설정'),
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.1)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      SwitchListTile(
                        title: const Text('시작 전 알림', style: TextStyle(fontSize: 16)),
                        subtitle: Text(_hasNotification ? '알림 켜짐' : '알림 꺼짐'),
                        value: _hasNotification,
                        onChanged: (v) => setState(() => _hasNotification = v),
                        secondary: Icon(
                          _hasNotification ? Icons.notifications_active_outlined : Icons.notifications_off_outlined,
                          color: _hasNotification ? Theme.of(context).colorScheme.primary : Colors.grey,
                        ),
                      ),
                      if (_hasNotification) ...[
                        const Divider(),
                        DropdownButtonFormField<int>(
                          value: _reminderMinutes,
                          items: const [
                            DropdownMenuItem(value: 10, child: Text('10분 전')),
                            DropdownMenuItem(value: 30, child: Text('30분 전')),
                            DropdownMenuItem(value: 60, child: Text('1시간 전')),
                            DropdownMenuItem(value: 120, child: Text('2시간 전')),
                            DropdownMenuItem(value: 1440, child: Text('1일 전')),
                          ],
                          onChanged: (v) => setState(() => _reminderMinutes = v ?? 60),
                          decoration: const InputDecoration(
                            labelText: '알림 시간 선택',
                            border: InputBorder.none,
                            prefixIcon: Icon(Icons.timer_outlined),
                          ),
                        ),
                      ],
                      const Divider(),
                      ref.watch(profileListProvider).when(
                        data: (profiles) {
                          // Safety check: ensure the selected PDF URL exists in the profiles
                          final exists = _selectedPdfUrl == null || profiles.any((p) => p.fileUrl == _selectedPdfUrl);
                          final safeValue = exists ? _selectedPdfUrl : null;
                          
                          return DropdownButtonFormField<String>(
                            value: safeValue,
                            items: [
                              const DropdownMenuItem(value: null, child: Text('첨부할 프로필 선택 안함')),
                              ...profiles.where((p) => p.fileUrl != null).map((p) => DropdownMenuItem(
                                value: p.fileUrl, 
                                child: Text(p.name ?? '제목 없음', overflow: TextOverflow.ellipsis)
                              )),
                            ],
                            onChanged: (v) => setState(() => _selectedPdfUrl = v),
                            decoration: const InputDecoration(
                              labelText: '프로필 PDF 첨부',
                              border: InputBorder.none,
                              prefixIcon: Icon(Icons.picture_as_pdf_outlined),
                            ),
                          );
                        },
                        loading: () => const LinearProgressIndicator(),
                        error: (_, __) => const Text('프로필을 불러올 수 없습니다.'),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // 장소 및 상세 내용 섹션
              _buildSectionTitle('장소 및 상세 내용'),
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.1)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _locationController,
                        decoration: const InputDecoration(
                          labelText: '촬영 장소',
                          prefixIcon: Icon(Icons.location_on_outlined),
                          border: InputBorder.none,
                        ),
                      ),
                      const Divider(),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _departureController,
                              decoration: const InputDecoration(
                                labelText: '출발지',
                                prefixIcon: Icon(Icons.my_location),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                          Container(width: 1, height: 30, color: Theme.of(context).dividerColor.withOpacity(0.2)),
                          Expanded(
                            child: TextFormField(
                              controller: _arrivalController,
                              decoration: const InputDecoration(
                                labelText: '도착지',
                                prefixIcon: Icon(Icons.flag_outlined),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Divider(),
                      TextFormField(
                        controller: _contentController,
                        maxLines: 4,
                        decoration: const InputDecoration(
                          labelText: '기타 상세 내용',
                          alignLabelWithHint: true,
                          border: InputBorder.none,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // 저장 버튼
              ElevatedButton(
                onPressed: _isLoading ? null : _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: _isLoading ? 0 : 2,
                ),
                child: _isLoading 
                  ? const SizedBox(
                      height: 24, 
                      width: 24, 
                      child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(Colors.white))
                    )
                  : Text(
                      widget.schedule == null ? '일정 등록하기' : '수정 완료',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).colorScheme.primary.withOpacity(0.8),
        ),
      ),
    );
  }

  Widget _buildDateTimePickerTile({
    required IconData icon,
    required String label,
    required DateTime dateTime,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(label, style: const TextStyle(fontSize: 13, color: Colors.grey)),
      subtitle: Text(
        DateFormat('yyyy년 MM월 dd일 (EE)  HH:mm', 'ko_KR').format(dateTime),
        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.black87),
      ),
      trailing: const Icon(Icons.chevron_right, size: 20),
    );
  }
}
