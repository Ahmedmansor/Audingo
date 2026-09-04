import 'package:fimber/fimber.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:injectable/injectable.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

abstract class NotificationService {
  Future<void> initialize();
  Future<void> scheduleDailyStudyReminder({
    required int hour,
    required int minute,
  });
  Future<void> showInstantNotification({
    required String title,
    required String body,
  });
  Future<void> cancelStudyReminder();
}


@Singleton(as: NotificationService)
class NotificationServiceImpl implements NotificationService {
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  static const int _dailyReminderNotificationId = 1001;

  @override
  Future<void> initialize() async {
    try {
      tz.initializeTimeZones();

      const androidSettings =
          AndroidInitializationSettings('@mipmap/ic_launcher');
      const iosSettings = DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true,
      );

      const initSettings = InitializationSettings(
        android: androidSettings,
        iOS: iosSettings,
      );

      await _localNotifications.initialize(initSettings);

      final androidImplementation = _localNotifications
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();
      if (androidImplementation != null) {
        await androidImplementation.requestNotificationsPermission();
        await androidImplementation.requestExactAlarmsPermission();
      }

      Fimber.i('NotificationService initialized successfully with Android permissions');
    } catch (e, stack) {
      Fimber.e('Failed to initialize NotificationService: $e',
          ex: e, stacktrace: stack);
    }
  }


  @override
  Future<void> scheduleDailyStudyReminder({
    required int hour,
    required int minute,
  }) async {
    try {
      await cancelStudyReminder();

      final now = tz.TZDateTime.now(tz.local);
      var scheduledDate = tz.TZDateTime(
        tz.local,
        now.year,
        now.month,
        now.day,
        hour,
        minute,
      );

      if (scheduledDate.isBefore(now)) {
        scheduledDate = scheduledDate.add(const Duration(days: 1));
      }

      const androidDetails = AndroidNotificationDetails(
        'audingo_daily_study_channel',
        'Daily Study Reminders',
        channelDescription:
            'Motivational daily reminders to practice English on Audingo',
        importance: Importance.max,
        priority: Priority.high,
        showWhen: true,
      );

      const iosDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      );

      const notificationDetails = NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      );

      await _localNotifications.zonedSchedule(
        _dailyReminderNotificationId,
        'حان وقت الدراسة! 🎧',
        'استمع لأغنيتك أو مقطعك المفضل اليوم وطوّر لغتك الإنجليزية مع Audingo.',
        scheduledDate,
        notificationDetails,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.time,
      );

      Fimber.i(
          'Daily study reminder scheduled successfully for $hour:${minute.toString().padLeft(2, '0')}');
    } catch (e, stack) {
      Fimber.e('Error scheduling daily study reminder: $e',
          ex: e, stacktrace: stack);
    }
  }

  @override
  Future<void> showInstantNotification({
    required String title,
    required String body,
  }) async {
    try {
      const androidDetails = AndroidNotificationDetails(
        'audingo_daily_study_channel',
        'Daily Study Reminders',
        channelDescription:
            'Motivational daily reminders to practice English on Audingo',
        importance: Importance.max,
        priority: Priority.high,
        showWhen: true,
      );

      const iosDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
      );

      const notificationDetails = NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      );

      await _localNotifications.show(
        999,
        title,
        body,
        notificationDetails,
      );
      Fimber.i('Instant notification shown successfully');
    } catch (e, stack) {
      Fimber.e('Error showing instant notification: $e',
          ex: e, stacktrace: stack);
    }
  }

  @override
  Future<void> cancelStudyReminder() async {
    try {
      await _localNotifications.cancel(_dailyReminderNotificationId);
      Fimber.i('Daily study reminder cancelled');
    } catch (e, stack) {
      Fimber.e('Error cancelling study reminder: $e', ex: e, stacktrace: stack);
    }
  }
}

