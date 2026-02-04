// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../model/remider_model.dart';
// import '../bloc/flutter_event.dart';
// import '../bloc/flutter_state.dart';
// import '../services/time_schedule.dart';
// import '../services/notification.dart';

// //in this class we first call event and state
// //bloc will listen the ReminderEvent and  emit by Reminderstate
// class ReminderBloc extends Bloc<ReminderEvent, ReminderState> {
//   ReminderBloc() : super(ReminderInitial()) {
//     add(LoadReminderEvent());

//     on<LoadReminderEvent>((event, emit) {
//       emit(const ReminderLoaded(autoEnabled: false, reminders: []));
//     });

//     on<EnableAutoEvent>((event, emit) {
//       final state = this.state as ReminderLoaded;

//       emit(state.copyWith(autoEnabled: true));
//     });

//     on<DisableAutoEvent>((event, emit) {
//       final state = this.state as ReminderLoaded;

//       emit(state.copyWith(autoEnabled: false));
//     });

//     on<AddCustomEvent>((event, emit) {
//       final state = this.state as ReminderLoaded;

//       final updatedList = List<ReminderModel>.from(state.reminders)
//         ..add(ReminderModel(time: event.time));

//       emit(state.copyWith(reminders: updatedList));
//     });
//   }

//     on<EnableAutoEvent>(_enableAuto);
//     on<DisableAutoEvent>(_disableAuto);
//     on<AddCustomEvent>(_addCustom);
//     on<DeleteCustomEvent>(_deleteCustom);
//   }
//   // final List<ReminderModel> _reminders = [];
//   // bool _autoEnabled = false;

//   void _enableAuto(EnableAutoEvent event, Emitter<ReminderState> emit) {
//     final autoReminder = ReminderScheduler.scheduleAutoReminders();
//     emit(
//       state.copyWith(
//         autoEnabled: true,
//         reminders: [...state.reminders, ...autoReminder],
//       ),
//     );
//   }

//   void _disableAuto(DisableAutoEvent event, Emitter<ReminderState> emit) {
//     for (var r in state.reminders.where((e) => e.isAuto!)) {
//       NotificationService.cancelReminder(r.id!);
//     }
//     emit(
//       state.copyWith(
//         autoEnabled: false,
//         reminders: state.reminders.where((e) => !e.isAuto!).toList(),
//       ),
//     );
//   }

//   void _addCustom(AddCustomEvent event, Emitter<ReminderState> emit) {
//     print("Custom reminder added at ${event.time}");
//     final id = DateTime.now().millisecondsSinceEpoch ~/ 1000;

//     NotificationService.schedule(id: id, time: event.time);

//     emit(
//       state.copyWith(
//         reminders: [
//           ...state.reminders,
//           ReminderModel(id: id, time: event.time, isAuto: false),
//         ],
//       ),
//     );
//   }

//   void _deleteCustom(DeleteCustomEvent event, Emitter<ReminderState> emit) {
//     NotificationService.cancelReminder(event.id);

//     emit(
//       state.copyWith(
//         reminders: state.reminders.where((r) => r.id != event.id).toList(),
//       ),
//     );
//   }
// }

import 'package:flutter_bloc/flutter_bloc.dart';
import 'flutter_event.dart';
import 'flutter_state.dart';
import '../model/remider_model.dart';
import '../services/notification.dart';

class ReminderBloc extends Bloc<ReminderEvent, ReminderState> {
  ReminderBloc() : super(ReminderInitial()) {
    emit(ReminderLoaded(autoEnabled: _autoEnabled, reminders: _reminders));

    on<EnableAutoEvent>(_enableAuto);
    on<DisableAutoEvent>(_disableAuto);
    on<AddCustomEvent>(_addCustom);
    on<DeleteCustomEvent>(_deleteReminder);
  }

  final List<ReminderModel> _reminders = [];
  bool _autoEnabled = false;

  void _enableAuto(EnableAutoEvent event, Emitter<ReminderState> emit) {
    _autoEnabled = true;
    final now = DateTime.now();
    print("Auto reminder enabled at: $now");

    emit(ReminderLoaded(reminders: _reminders, autoEnabled: _autoEnabled));
  }

  void _disableAuto(DisableAutoEvent event, Emitter<ReminderState> emit) {
    _autoEnabled = false;
    final now = DateTime.now();
    print("Auto reminder disabled at: $now");

    emit(ReminderLoaded(reminders: _reminders, autoEnabled: _autoEnabled));
  }

  void _addCustom(AddCustomEvent event, Emitter<ReminderState> emit) {
    print("Custom reminder added at ${event.time}");
    final reminder = ReminderModel(
      id: DateTime.now().millisecondsSinceEpoch,
      time: event.time,
      isAuto: false,
    );

    _reminders.add(reminder);

    NotificationService.schedule(id: reminder.id, time: reminder.time);

    emit(ReminderLoaded(reminders: _reminders, autoEnabled: _autoEnabled));
  }

  void _deleteReminder(DeleteCustomEvent event, Emitter<ReminderState> emit) {
    _reminders.removeWhere((r) => r.id == event.id);

    NotificationService.cancelReminder(event.id);

    emit(ReminderLoaded(reminders: _reminders, autoEnabled: _autoEnabled));
  }
}
