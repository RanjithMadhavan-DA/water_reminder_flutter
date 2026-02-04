import '../model/remider_model.dart';
import 'notification.dart';

class ReminderScheduler {
  static List<ReminderModel> scheduleAutoReminders() {
    final now = DateTime.now();
    List<ReminderModel> reminders = [];

    for (int i = 1; i <= 12; i++) {
      final time = now.add(Duration(hours: i * 2));

      NotificationService.schedule(id: i, time: time);

      reminders.add(ReminderModel(id: i, time: time, isAuto: true));
    }

    return reminders;
  }
}
