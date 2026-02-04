import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tzData;

class NotificationService {
  //create notification plugin

  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();
  // call once when app stars
  static Future<void> init() async {
    //need correct date time
    tzData.initializeTimeZones();

    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    //app notification
    const iniSetting = InitializationSettings(android: android);

    await _notifications.initialize(settings: iniSetting);
  }

  static Future<void> schedule({int? id, DateTime? time}) async {
    await _notifications.zonedSchedule(
      id: id!,
      title: 'Time to Drink Water',
      body: 'Stay Hydrated',
      scheduledDate: tz.TZDateTime.from(time!, tz.local),
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          'water_channel',
          'water Reminder',
          importance: Importance.high,
          priority: Priority.high,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }

  static Future<void> cancelReminder(int id) async {
    await _notifications.cancel(id: id);
  }
}
