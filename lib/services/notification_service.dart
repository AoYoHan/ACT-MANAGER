import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:flutter_timezone/flutter_timezone.dart';
import '../models/schedule.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notificationsPlugin = FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    // Initialize timezone
    tz.initializeTimeZones();
    final String timeZoneName = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(timeZoneName));

    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/launcher_icon');

    const DarwinInitializationSettings initializationSettingsIOS = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    await _notificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (details) {
        // Handle notification tap
      },
    );

    await requestPermissions();
  }

  Future<void> requestPermissions() async {
    final androidImplementation =
        _notificationsPlugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    
    if (androidImplementation != null) {
      // Request normal notification permission (Android 13+)
      await androidImplementation.requestNotificationsPermission();
      // Request exact alarm permission (Android 12+)
      try {
        final bool? granted = await androidImplementation.requestExactAlarmsPermission();
        print('Exact Alarm Permission: $granted');
      } catch (e) {
        print('Error requesting exact alarm permission: $e');
      }
    }
  }

  Future<void> scheduleNotification(Schedule schedule) async {
    if (!schedule.hasNotification) return;

    final scheduledDate = schedule.startAt.subtract(Duration(minutes: schedule.reminderMinutes));
    if (scheduledDate.isBefore(DateTime.now())) return;

    final id = schedule.id.hashCode;

    try {
      // Try scheduling with exact timing
      await _notificationsPlugin.zonedSchedule(
        id,
        '일정 알림: ${schedule.title}',
        '잠시 후 일정이 시작됩니다.',
        tz.TZDateTime.from(scheduledDate, tz.local),
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'schedule_channel',
            '일정 알림',
            channelDescription: '일정 시작 전 알림을 보냅니다.',
            importance: Importance.max,
            priority: Priority.high,
          ),
          iOS: DarwinNotificationDetails(),
        ),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
      );
    } catch (e) {
      // If exact alarm is not permitted (exact_alarms_not_permitted), fallback to inexact
      if (e.toString().contains('exact_alarms_not_permitted')) {
        await _notificationsPlugin.zonedSchedule(
          id,
          '일정 알림: ${schedule.title}',
          '잠시 후 일정이 시작됩니다.',
          tz.TZDateTime.from(scheduledDate, tz.local),
          const NotificationDetails(
            android: AndroidNotificationDetails(
              'schedule_channel',
              '일정 알림',
              channelDescription: '일정 시작 전 알림을 보냅니다.',
              importance: Importance.max,
              priority: Priority.high,
            ),
            iOS: DarwinNotificationDetails(),
          ),
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
        );
      } else {
        rethrow;
      }
    }
  }

  Future<void> cancelNotification(String scheduleId) async {
    await _notificationsPlugin.cancel(scheduleId.hashCode);
  }
}
