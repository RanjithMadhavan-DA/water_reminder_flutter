import '../model/remider_model.dart';
import 'package:equatable/equatable.dart';

// class ReminderState extends Equatable {
//   //..here is the ui reads
//   final bool autoEnabled;
//   final List<ReminderModel> reminders;

//   ReminderState({required this.autoEnabled, required this.reminders});

//   ReminderState copyWith({bool? autoEnabled, List<ReminderModel>? reminders}) {
//     return ReminderState(
//       autoEnabled: autoEnabled ?? this.autoEnabled,
//       reminders: reminders ?? this.reminders,
//     );
//   }

//   @override
//   List<Object?> get props => [reminders, autoEnabled];
// }

abstract class ReminderState extends Equatable {
  const ReminderState();

  @override
  List<Object?> get props => [];
}

class ReminderInitial extends ReminderState {
  const ReminderInitial();
}

class ReminderLoaded extends ReminderState {
  final bool autoEnabled;
  final List<ReminderModel> reminders;

  const ReminderLoaded({required this.autoEnabled, required this.reminders});

  ReminderLoaded copyWith({bool? autoEnabled, List<ReminderModel>? reminders}) {
    return ReminderLoaded(
      autoEnabled: autoEnabled ?? this.autoEnabled,
      reminders: reminders ?? this.reminders,
    );
  }

  @override
  List<Object?> get props => [autoEnabled, reminders];
}

// class ReminderError extends ReminderState {}
