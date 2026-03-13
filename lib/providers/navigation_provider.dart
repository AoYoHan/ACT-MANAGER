import 'package:flutter_riverpod/flutter_riverpod.dart';

final selectedTabProvider = StateProvider<int>((ref) => 0);
final calendarFocusedDateProvider = StateProvider<DateTime>((ref) => DateTime.now());
final calendarSelectedDateProvider = StateProvider<DateTime?>((ref) => DateTime.now());
