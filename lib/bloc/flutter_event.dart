import 'package:equatable/equatable.dart';

abstract class ReminderEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadReminderEvent extends ReminderEvent {}

//..Enabling auto event
class EnableAutoEvent extends ReminderEvent {}

//..Disabling auto event
class DisableAutoEvent extends ReminderEvent {}

//..Add Custom Event

class AddCustomEvent extends ReminderEvent {
  final DateTime time;
  AddCustomEvent(this.time);

  @override
  List<Object?> get props => [time];
}
//..Delete Custom Event

class DeleteCustomEvent extends ReminderEvent {
  final int id;
  DeleteCustomEvent(this.id);

  @override
  List<Object?> get props => [id];
}
