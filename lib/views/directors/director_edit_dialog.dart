import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/director.dart';
import '../../providers/director_provider.dart';
import '../../providers/auth_provider.dart';

class DirectorEditDialog extends ConsumerStatefulWidget {
  final Director? director;
  const DirectorEditDialog({super.key, this.director});

  @override
  ConsumerState<DirectorEditDialog> createState() => _DirectorEditDialogState();
}

class _DirectorEditDialogState extends ConsumerState<DirectorEditDialog> {
  late TextEditingController _nameController;
  late TextEditingController _contactController;
  late TextEditingController _emailController;
  late TextEditingController _affiliationController;
  bool _isLoading = false;
  int? _selectedLevel;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.director?.name);
    _contactController = TextEditingController(text: widget.director?.contact);
    _emailController = TextEditingController(text: widget.director?.email);
    _affiliationController = TextEditingController(text: widget.director?.affiliation);
    _selectedLevel = widget.director?.collaborationLevel;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _contactController.dispose();
    _emailController.dispose();
    _affiliationController.dispose();
    super.dispose();
  }

  void _save() async {
    if (_isLoading) return;
    
    final user = ref.read(userProvider);
    if (user == null) return;

    final email = _emailController.text.trim();
    if (email.isNotEmpty) {
      final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
      if (!emailRegex.hasMatch(email)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('유효한 이메일 형식이 아닙니다.')),
        );
        return;
      }
    }

    final contact = _contactController.text.trim().replaceAll('-', ''); // Remove hyphens if any
    if (contact.isNotEmpty) {
      final phoneRegex = RegExp(r'^\d{9,11}$');
      if (!phoneRegex.hasMatch(contact)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('유효한 연락처 형식이 아닙니다. (숫자만 입력해 주세요)')),
        );
        return;
      }
    }

    setState(() {
      _isLoading = true;
    });

    final director = Director(
      id: widget.director?.id ?? '', // ID handled by DB for create
      userId: user.id,
      name: _nameController.text.trim(),
      contact: contact,
      email: email,
      affiliation: _affiliationController.text.trim(),
      collaborationLevel: _selectedLevel,
    );

    try {
      if (widget.director == null) {
        await ref.read(directorListProvider.notifier).addDirector(director);
      } else {
        await ref.read(directorListProvider.notifier).updateDirector(director);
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
    return AlertDialog(
      title: Text(widget.director == null ? '디렉터 추가' : '디렉터 수정'),
      content: SingleChildScrollView(
        child: Column(
          children: [
            TextField(controller: _nameController, decoration: const InputDecoration(labelText: '이름')),
            TextField(
              controller: _contactController, 
              decoration: const InputDecoration(
                labelText: '연락처',
                hintText: '숫자만 입력 (예: 01012345678)',
                helperText: '하이픈(-) 없이 숫자만 입력해 주세요.',
              ),
              keyboardType: TextInputType.phone,
            ),
            TextField(controller: _emailController, decoration: const InputDecoration(labelText: '이메일')),
            TextField(controller: _affiliationController, decoration: const InputDecoration(labelText: '소속')),
            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('협업도', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildLevelIcon(null, '자동'),
                _buildLevelIcon(1, '최하'),
                _buildLevelIcon(2, '하'),
                _buildLevelIcon(3, '보통'),
                _buildLevelIcon(4, '중상'),
                _buildLevelIcon(5, '최상'),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: _isLoading ? null : () => Navigator.pop(context), child: const Text('취소')),
        ElevatedButton(
          onPressed: _isLoading ? null : _save, 
          child: _isLoading 
            ? const SizedBox(height: 16, width: 16, child: CircularProgressIndicator(strokeWidth: 2))
            : const Text('저장'),
        ),
      ],
    );
  }

  Widget _buildLevelIcon(int? level, String label) {
    final isSelected = _selectedLevel == level;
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
        iconData = Icons.auto_awesome;
        color = Colors.blue;
    }

    return GestureDetector(
      onTap: () => setState(() => _selectedLevel = level),
      child: Column(
        children: [
          Icon(
            iconData,
            color: isSelected ? color : Colors.grey,
            size: 32,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: isSelected ? color : Colors.grey,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
