import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final _plugin = FlutterLocalNotificationsPlugin();
  static bool _initialized = false;

  // ── 알림 ID ───────────────────────────────────────────────────────────────
  static const int _idMorning   = 1001;
  static const int _idAfternoon = 1002;
  static const int _idEvening   = 1003;

  // ── 알림 내용 ──────────────────────────────────────────────────────────────
  static const _notifications = [
    (id: _idMorning,   hour: 8,  min: 0,  title: '🌅 Good morning!',          body: 'Start your day with Zenny. Open your mind with 2 min breathing ✨'),
    (id: _idAfternoon, hour: 15, min: 0,  title: '☀️ Take a mindful break',  body: 'How are you feeling right now? Hana is waiting for you 💙'),
    (id: _idEvening,   hour: 20, min: 0,  title: '🌙 Wind down your day',    body: 'You did great today. Close the day with an evening meditation 🧘'),
  ];

  // ── 초기화 ─────────────────────────────────────────────────────────────────
  static Future<void> init() async {
    if (kIsWeb) return; // 웹은 미지원
    if (_initialized) return;

    tz.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Asia/Seoul'));

    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios     = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    await _plugin.initialize(
      const InitializationSettings(android: android, iOS: ios),
    );

    _initialized = true;
  }

  // ── 권한 요청 ──────────────────────────────────────────────────────────────
  static Future<bool> requestPermission() async {
    if (kIsWeb) return false;
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    final ios = _plugin.resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>();

    bool granted = true;
    if (android != null) {
      granted = await android.requestNotificationsPermission() ?? false;
      await android.requestExactAlarmsPermission();
    }
    if (ios != null) {
      granted = await ios.requestPermissions(alert: true, badge: true, sound: true) ?? false;
    }
    return granted;
  }

  // ── 알림 스케줄 등록 ───────────────────────────────────────────────────────
  static Future<void> scheduleDailyReminders() async {
    if (kIsWeb) return;
    await init();

    const androidDetails = AndroidNotificationDetails(
      'zenny_daily',
      'Zenny Daily Reminders',
      channelDescription: 'Morning, afternoon & evening mindfulness reminders',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
      playSound: true,
    );
    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );
    const details = NotificationDetails(android: androidDetails, iOS: iosDetails);

    // 기존 알림 취소 후 재등록
    await cancelAll();

    for (final n in _notifications) {
      final scheduledTime = _nextInstance(n.hour, n.min);
      await _plugin.zonedSchedule(
        n.id,
        n.title,
        n.body,
        scheduledTime,
        details,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: DateTimeComponents.time, // 매일 반복
      );
    }
  }

  // ── 알림 전체 취소 ─────────────────────────────────────────────────────────
  static Future<void> cancelAll() async {
    if (kIsWeb) return;
    await _plugin.cancelAll();
  }

  // ── 개별 토글 ──────────────────────────────────────────────────────────────
  static Future<void> setEnabled(bool enabled) async {
    if (enabled) {
      await scheduleDailyReminders();
    } else {
      await cancelAll();
    }
  }

  // ── 헬퍼: 다음 알림 시간 계산 ─────────────────────────────────────────────
  static tz.TZDateTime _nextInstance(int hour, int min) {
    final seoul = tz.getLocation('Asia/Seoul');
    final now   = tz.TZDateTime.now(seoul);
    var scheduled = tz.TZDateTime(seoul, now.year, now.month, now.day, hour, min);
    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }
}
