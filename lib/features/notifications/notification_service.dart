import 'dart:io';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  NotificationService() : _plugin = FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;

    tz.initializeTimeZones();

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');

    const darwinInit = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    const initSettings = InitializationSettings(android: androidInit, iOS: darwinInit);

    await _plugin.initialize(
      onDidReceiveNotificationResponse: (NotificationResponse details) {},
      settings: initSettings,
    );

    _initialized = true;
  }

  Future<bool> ensurePermission() async {
    try {
      if (Platform.isAndroid) {
        final status = await Permission.notification.request();
        if (await Permission.scheduleExactAlarm.isDenied) {
          await Permission.scheduleExactAlarm.request();
        }
        return status.isGranted;
      }
      if (Platform.isIOS || Platform.isMacOS) {
        final impl = _plugin
            .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
        final ok = await impl?.requestPermissions(alert: true, badge: true, sound: true);
        return ok ?? false;
      }
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<void> scheduleBirthday({
    required int notifId,
    required DateTime dateTime,
    required String title,
    required String body,
    required String payload,
  }) async {
    try {
      await init();
      final permitted = await ensurePermission();
      if (!permitted) return;

      const androidDetails = AndroidNotificationDetails(
        'birthday_reminders',
        'Tug\'ilgan kunlar',
        channelDescription: 'Tug\'ilgan kun eslatmalari kanali',
        importance: Importance.max,
        priority: Priority.high,
      );

      const details = NotificationDetails(android: androidDetails);
      final scheduledDate = tz.TZDateTime.from(dateTime, tz.local);

      if (scheduledDate.isBefore(tz.TZDateTime.now(tz.local))) return;

      await _plugin.zonedSchedule(
        id: notifId,
        title: title,
        body: body,
        scheduledDate: scheduledDate,
        notificationDetails: details,
        payload: payload,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      );
    } catch (e) {
      print("Rejalashtirishda xato: $e");
    }
  }

  Future<void> showTestNotification() async {
    try {
      await init();
      const androidDetails = AndroidNotificationDetails(
        'test_channel',
        'Test Xabarnomasi',
        importance: Importance.max,
        priority: Priority.high,
      );

      const details = NotificationDetails(android: androidDetails);

      await _plugin.show(
        id: 999,
        title: 'Salom! 👋',
        body: 'Bly ilovasi xabarnomalari muvaffaqiyatli ishlayapti!',
        notificationDetails: details,
      );
    } catch (e) {
      throw Exception();
    }
  }

  Future<void> cancel(int notifId) async => await _plugin.cancel(id: notifId);
}
